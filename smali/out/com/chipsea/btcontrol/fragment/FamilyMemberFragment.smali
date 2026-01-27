.class public Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;
.super Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;
.source "FamilyMemberFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FamilyMemberFragment"


# instance fields
.field private mDataEngine:Lcom/chipsea/code/engine/DataEngine;

.field private mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

.field private mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

.field private mParentView:Landroid/view/View;

.field private mRoleInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

.field private memberAdapter:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)Ljava/util/ArrayList;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mRoleInfos:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)Lcom/chipsea/view/dialog/LoadDialog;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)V
    .registers 1

    .line 34
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->closeLoadDialog()V

    return-void
.end method

.method static synthetic access$400(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)Lcom/chipsea/code/engine/DataEngine;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-object p0
.end method

.method static synthetic access$500(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;)Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->memberAdapter:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    return-object p0
.end method

.method private cancel()V
    .registers 2

    .line 77
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

    if-eqz v0, :cond_7

    .line 78
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/TipDialog;->dismiss()V

    :cond_7
    return-void
.end method

.method private closeLoadDialog()V
    .registers 2

    .line 154
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    if-eqz v0, :cond_7

    .line 155
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/LoadDialog;->dismiss()V

    :cond_7
    return-void
.end method

.method private initValue()V
    .registers 8

    .line 83
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->findRoleALL()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mRoleInfos:Ljava/util/ArrayList;

    .line 84
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getMainRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v6

    .line 85
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chipsea/view/dialog/LoadDialog;->getShowDialog(Landroid/content/Context;)Lcom/chipsea/view/dialog/LoadDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mLoadDialog:Lcom/chipsea/view/dialog/LoadDialog;

    const/4 v0, 0x0

    .line 86
    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->memberAdapter:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    .line 87
    new-instance v0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mRoleInfos:Ljava/util/ArrayList;

    iget v4, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->width:I

    int-to-float v1, v4

    const v5, 0x3fb33333    # 1.4f

    mul-float v1, v1, v5

    float-to-int v5, v1

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;III)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->memberAdapter:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    .line 88
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->gridView:Landroid/widget/GridView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->memberAdapter:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 89
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->gridView:Landroid/widget/GridView;

    invoke-virtual {v0, p0}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method private initView()V
    .registers 6

    .line 93
    new-instance v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    .line 94
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->family_gridview:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/GridView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->gridView:Landroid/widget/GridView;

    .line 95
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->editer_tv:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->editerTv:Landroid/widget/TextView;

    .line 96
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->family_empty_bg:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->emptyBg:Landroid/widget/ImageView;

    .line 97
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->title_tv:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->title:Landroid/widget/TextView;

    .line 98
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->title_ll:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->titleLl:Landroid/widget/LinearLayout;

    .line 99
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->titleLl:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/chipsea/code/util/ScreenUtils;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-virtual {v0, v2, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 100
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->editerTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 101
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->title:Landroid/widget/TextView;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->menuFamily:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->editerTv:Landroid/widget/TextView;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->edit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    const/4 v1, 0x1

    new-array v3, v1, [Landroid/widget/TextView;

    iget-object v4, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->title:Landroid/widget/TextView;

    aput-object v4, v3, v2

    invoke-static {v0, v3}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setNumTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    .line 104
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    new-array v1, v1, [Landroid/widget/TextView;

    iget-object v3, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v3, v3, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->editerTv:Landroid/widget/TextView;

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setTextTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    .line 105
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->editerTv:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->gridView:Landroid/widget/GridView;

    invoke-virtual {v0, p0}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 108
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    return-void
.end method

.method private onDeleteDialog(I)V
    .registers 6

    .line 160
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

    if-nez v0, :cond_22

    .line 161
    new-instance v0, Lcom/chipsea/view/dialog/TipDialog;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    iget-object v2, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v2, v2, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->gridView:Landroid/widget/GridView;

    invoke-virtual {v2}, Landroid/widget/GridView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v3, -0x2

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/dialog/TipDialog;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

    .line 163
    sget v1, Lcom/leaone/btcontrol/main/R$string;->memberDeleteTip:I

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/TipDialog;->setText(I)V

    .line 166
    :cond_22
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

    invoke-virtual {v0}, Lcom/chipsea/view/dialog/TipDialog;->showDialog()V

    .line 167
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mDeleteDialog:Lcom/chipsea/view/dialog/TipDialog;

    new-instance v1, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;

    invoke-direct {v1, p0, p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$1;-><init>(Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;I)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/TipDialog;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setDeleteState()V
    .registers 3

    .line 149
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->memberAdapter:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->setDeleleable(Z)V

    .line 150
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->editerTv:Landroid/widget/TextView;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->edit:I

    invoke-virtual {p0, v1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 113
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->editerTv:Landroid/widget/TextView;

    if-ne p1, v0, :cond_35

    .line 114
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->memberAdapter:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->isDeleteable()Z

    move-result p1

    if-eqz p1, :cond_22

    .line 115
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->memberAdapter:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->setDeleleable(Z)V

    .line 116
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->editerTv:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->edit:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_35

    .line 118
    :cond_22
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->memberAdapter:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->setDeleleable(Z)V

    .line 119
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mViewHolder:Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment$ViewHolder;->editerTv:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/main/R$string;->cancel:I

    invoke-virtual {p0, v0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_35
    :goto_35
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 56
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->fragment_family_member:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mParentView:Landroid/view/View;

    .line 57
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->initView()V

    .line 58
    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 59
    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p2

    invoke-interface {p2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 60
    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 p1, p1, 0x3

    add-int/lit8 p1, p1, -0x8

    iput p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->width:I

    .line 61
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mParentView:Landroid/view/View;

    return-object p1
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 126
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->memberAdapter:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->getCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-ne p3, p1, :cond_3a

    .line 127
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->setDeleteState()V

    .line 128
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mDataEngine:Lcom/chipsea/code/engine/DataEngine;

    invoke-virtual {p1}, Lcom/chipsea/code/engine/DataEngine;->findRoleALL()Ljava/util/ArrayList;

    move-result-object p1

    .line 129
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x7

    if-le p1, p2, :cond_24

    .line 130
    sget p1, Lcom/leaone/btcontrol/main/R$string;->myselfNoAdd:I

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->print(Ljava/lang/String;)V

    return-void

    .line 133
    :cond_24
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    const-class p3, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 134
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->startActivity(Landroid/content/Intent;)V

    .line 135
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    sget p2, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget p3, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p1, p2, p3}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void

    .line 138
    :cond_3a
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->memberAdapter:Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->isDeleteable()Z

    move-result p1

    if-eqz p1, :cond_46

    .line 139
    invoke-direct {p0, p3}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->onDeleteDialog(I)V

    goto :goto_68

    .line 141
    :cond_46
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    const-class p4, Lcom/chipsea/btcontrol/activity/family/FamilyMemberActivity;

    invoke-direct {p1, p2, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 142
    sget-object p2, Lcom/chipsea/mode/RoleInfo;->ROLE_KEY:Ljava/lang/String;

    iget-object p4, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->mRoleInfos:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/io/Serializable;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 143
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->startActivity(Landroid/content/Intent;)V

    .line 144
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->instance:Landroid/app/Activity;

    sget p2, Lcom/leaone/btcontrol/main/R$anim;->slide_right_in:I

    sget p3, Lcom/leaone/btcontrol/main/R$anim;->slide_left_out:I

    invoke-virtual {p1, p2, p3}, Landroid/app/Activity;->overridePendingTransition(II)V

    :goto_68
    return-void
.end method

.method public onPause()V
    .registers 1

    .line 72
    invoke-super {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;->onPause()V

    .line 73
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->cancel()V

    return-void
.end method

.method public onResume()V
    .registers 1

    .line 66
    invoke-super {p0}, Lcom/chipsea/btcontrol/newversion/view/fragment/BaseFragment;->onResume()V

    .line 67
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/FamilyMemberFragment;->initValue()V

    return-void
.end method
