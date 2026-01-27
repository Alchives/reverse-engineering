.class public Lcom/chipsea/btcontrol/fragment/DeviceFragment;
.super Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;
.source "DeviceFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "DeviceFragment"


# instance fields
.field private mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mTipDialog:Lcom/chipsea/view/dialog/TipDialog;

.field private mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/fragment/DeviceFragment;)Lcom/chipsea/code/engine/CsBtEngine;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/fragment/DeviceFragment;)Lcom/chipsea/view/dialog/TipDialog;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mTipDialog:Lcom/chipsea/view/dialog/TipDialog;

    return-object p0
.end method

.method private initView(Landroid/view/View;)V
    .registers 4

    .line 80
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/engine/CsBtEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/CsBtEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mCsBtEngine:Lcom/chipsea/code/engine/CsBtEngine;

    .line 81
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 83
    new-instance v0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/DeviceFragment;Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    .line 84
    sget v1, Lcom/leaone/btcontrol/main/R$id;->device_unbound:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->unbound:Landroid/widget/RelativeLayout;

    .line 85
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->device_info:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->info:Landroid/widget/RelativeLayout;

    .line 86
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->setting_back:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->back:Landroid/widget/ImageView;

    .line 87
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->title_ll:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, v0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->titleLl:Landroid/widget/LinearLayout;

    .line 88
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->titleLl:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 89
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->unbound:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->info:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->back:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 35
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->unbound:Landroid/widget/RelativeLayout;

    if-ne p1, v0, :cond_41

    .line 36
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mTipDialog:Lcom/chipsea/view/dialog/TipDialog;

    if-nez p1, :cond_3b

    .line 37
    new-instance p1, Lcom/chipsea/view/dialog/TipDialog;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->info:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v2, -0x2

    invoke-direct {p1, v0, v1, v2}, Lcom/chipsea/view/dialog/TipDialog;-><init>(Landroid/content/Context;II)V

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mTipDialog:Lcom/chipsea/view/dialog/TipDialog;

    .line 39
    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingDeviceUnboundTip:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/dialog/TipDialog;->setText(I)V

    .line 40
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mTipDialog:Lcom/chipsea/view/dialog/TipDialog;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->unbound:I

    invoke-virtual {p1, v0}, Lcom/chipsea/view/dialog/TipDialog;->setRightButtonText(I)V

    .line 41
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mTipDialog:Lcom/chipsea/view/dialog/TipDialog;

    new-instance v0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/fragment/DeviceFragment$1;-><init>(Lcom/chipsea/btcontrol/fragment/DeviceFragment;)V

    invoke-virtual {p1, v0}, Lcom/chipsea/view/dialog/TipDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    :cond_3b
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mTipDialog:Lcom/chipsea/view/dialog/TipDialog;

    invoke-virtual {p1}, Lcom/chipsea/view/dialog/TipDialog;->showDialog()V

    goto :goto_6c

    .line 56
    :cond_41
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->info:Landroid/widget/RelativeLayout;

    if-ne p1, v0, :cond_61

    .line 57
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/chipsea/btcontrol/activity/setting/DeviceInfoActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->startActivity(Landroid/content/Intent;)V

    .line 58
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget v1, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentActivity;->overridePendingTransition(II)V

    goto :goto_6c

    .line 59
    :cond_61
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/DeviceFragment$ViewHolder;->back:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_6c

    .line 60
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->instance:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_6c
    :goto_6c
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 73
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->activity_device:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 74
    invoke-direct {p0, p1}, Lcom/chipsea/btcontrol/fragment/DeviceFragment;->initView(Landroid/view/View;)V

    return-object p1
.end method

.method public onPause()V
    .registers 1

    .line 97
    invoke-super {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;->onPause()V

    return-void
.end method
