.class public Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;
.super Lcom/chipsea/btcontrol/activity/CommonActivity;
.source "UnitSetActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mHttpsBusiness:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

.field private mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

.field private mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 21
    const-class v0, Lcom/chipsea/btcontrol/activity/setting/AccountActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->TAG:Ljava/lang/String;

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

    .line 53
    new-instance v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;-><init>(Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    .line 54
    sget v1, Lcom/leaone/btcontrol/main/R$id;->unit_gmi:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthM:Landroid/widget/ImageView;

    .line 55
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->unit_ychi:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthC:Landroid/widget/ImageView;

    .line 56
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->unit_sjin:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightJ:Landroid/widget/ImageView;

    .line 57
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->unit_gjin:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightKG:Landroid/widget/ImageView;

    .line 58
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->unit_ybang:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightB:Landroid/widget/ImageView;

    .line 59
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->unit_st:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightST:Landroid/widget/ImageView;

    .line 61
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->button_gmi:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthMButton:Landroid/widget/RelativeLayout;

    .line 62
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->button_ychi:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthCButton:Landroid/widget/RelativeLayout;

    .line 63
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->button_sjin:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightJButton:Landroid/widget/RelativeLayout;

    .line 64
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->button_gjin:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightKGButton:Landroid/widget/RelativeLayout;

    .line 65
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->button_ybang:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightBButton:Landroid/widget/RelativeLayout;

    .line 66
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->button_st:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightSTButton:Landroid/widget/RelativeLayout;

    .line 68
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthMButton:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthCButton:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightJButton:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightKGButton:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightBButton:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightSTButton:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    .line 76
    new-instance v0, Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mHttpsBusiness:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    .line 77
    new-instance v1, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$1;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$1;-><init>(Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->setApiImplListener(Lcom/chipsea/code/listener/ApiImplListener;)V

    .line 88
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntLengthUnit()I

    move-result v0

    const/16 v1, 0x579

    if-ne v0, v1, :cond_e3

    .line 90
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->lengthInch()V

    goto :goto_e6

    .line 92
    :cond_e3
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->lenthMetric()V

    .line 95
    :goto_e6
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v0

    if-ne v0, v1, :cond_f4

    .line 97
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->weightInch()V

    goto :goto_107

    :cond_f4
    const/16 v1, 0x57a

    if-ne v0, v1, :cond_fc

    .line 99
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->weightJin()V

    goto :goto_107

    :cond_fc
    const/16 v1, 0x57b

    if-ne v0, v1, :cond_104

    .line 101
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->weightST()V

    goto :goto_107

    .line 103
    :cond_104
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->weightMetric()V

    :goto_107
    return-void
.end method

.method private lengthInch()V
    .registers 3

    .line 147
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthM:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 148
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthC:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method private lenthMetric()V
    .registers 3

    .line 142
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthM:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 143
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthC:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method private weightInch()V
    .registers 3

    .line 166
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightJ:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 167
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightKG:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 168
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightB:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 169
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightST:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method private weightJin()V
    .registers 3

    .line 152
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightJ:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 153
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightKG:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 154
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightB:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 155
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightST:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method private weightMetric()V
    .registers 3

    .line 159
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightJ:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 160
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightKG:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 161
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightB:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 162
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightST:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method private weightST()V
    .registers 3

    .line 173
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightJ:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 174
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightKG:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 175
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightB:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_un_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 176
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightST:Landroid/widget/ImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->unit_selecte:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 45
    invoke-super {p0, p1}, Lcom/chipsea/btcontrol/activity/CommonActivity;->onCreate(Landroid/os/Bundle;)V

    .line 46
    sget p1, Lcom/leaone/btcontrol/main/R$layout;->activity_unit_set:I

    sget v0, Lcom/leaone/btcontrol/main/R$string;->settingUnit:I

    invoke-virtual {p0, p1, v0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->setContentSubView(II)V

    .line 47
    invoke-static {p0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    .line 48
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->initView()V

    return-void
.end method

.method protected onOtherClick(Landroid/view/View;)V
    .registers 7

    .line 109
    iget-object v0, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntLengthUnit()I

    move-result v0

    .line 110
    iget-object v1, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {v1}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v1

    .line 111
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthMButton:Landroid/widget/RelativeLayout;

    const/16 v3, 0x579

    const/16 v4, 0x578

    if-ne p1, v2, :cond_21

    .line 112
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->lenthMetric()V

    .line 114
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {p1, v4}, Lcom/chipsea/code/util/PrefsUtil;->setIntLengthUnit(I)V

    const/16 v0, 0x578

    goto :goto_75

    .line 115
    :cond_21
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->lengthCButton:Landroid/widget/RelativeLayout;

    if-ne p1, v2, :cond_32

    .line 116
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->lengthInch()V

    .line 118
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {p1, v3}, Lcom/chipsea/code/util/PrefsUtil;->setIntLengthUnit(I)V

    const/16 v0, 0x579

    goto :goto_75

    .line 119
    :cond_32
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightJButton:Landroid/widget/RelativeLayout;

    if-ne p1, v2, :cond_43

    .line 120
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->weightJin()V

    const/16 v1, 0x57a

    .line 122
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {p1, v1}, Lcom/chipsea/code/util/PrefsUtil;->setIntWeightUnit(I)V

    goto :goto_75

    .line 123
    :cond_43
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightKGButton:Landroid/widget/RelativeLayout;

    if-ne p1, v2, :cond_54

    .line 124
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->weightMetric()V

    .line 126
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {p1, v4}, Lcom/chipsea/code/util/PrefsUtil;->setIntWeightUnit(I)V

    const/16 v1, 0x578

    goto :goto_75

    .line 127
    :cond_54
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightBButton:Landroid/widget/RelativeLayout;

    if-ne p1, v2, :cond_65

    .line 128
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->weightInch()V

    .line 130
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {p1, v3}, Lcom/chipsea/code/util/PrefsUtil;->setIntWeightUnit(I)V

    const/16 v1, 0x579

    goto :goto_75

    .line 131
    :cond_65
    iget-object v2, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mViewHolder:Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity$ViewHolder;->weightSTButton:Landroid/widget/RelativeLayout;

    if-ne p1, v2, :cond_75

    .line 132
    invoke-direct {p0}, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->weightST()V

    const/16 v1, 0x57b

    .line 134
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    invoke-virtual {p1, v1}, Lcom/chipsea/code/util/PrefsUtil;->setIntWeightUnit(I)V

    .line 136
    :cond_75
    :goto_75
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->isAccountLogined()Z

    move-result p1

    if-eqz p1, :cond_82

    .line 137
    iget-object p1, p0, Lcom/chipsea/btcontrol/activity/setting/UnitSetActivity;->mHttpsBusiness:Lcom/chipsea/btcontrol/helper/HttpsBusiness;

    invoke-virtual {p1, v0, v1}, Lcom/chipsea/btcontrol/helper/HttpsBusiness;->updateUnit(II)V

    :cond_82
    return-void
.end method
