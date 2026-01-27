.class public Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;
.super Lcom/chipsea/view/dialog/BaseDialog;
.source "MatchRoleDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;
    }
.end annotation


# instance fields
.field private checker:Lcom/chipsea/code/business/DelayTimer;

.field private infos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

.field private matchMemberAdapter:Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;

.field private roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Ljava/util/List;Lcom/chipsea/code/business/DelayTimer;Z)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;",
            "Lcom/chipsea/code/business/DelayTimer;",
            "Z)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    .line 38
    iput-object p3, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->infos:Ljava/util/List;

    .line 39
    iput-object p2, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    .line 40
    iput-object p4, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->checker:Lcom/chipsea/code/business/DelayTimer;

    .line 41
    iget-object p4, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 42
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p4

    sget v0, Lcom/leaone/btcontrol/main/R$layout;->item_role_match:I

    const/4 v1, 0x0

    invoke-virtual {p4, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p4

    .line 43
    invoke-virtual {p0, p4}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->addView(Landroid/view/View;)V

    .line 44
    new-instance v0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    invoke-direct {v0, p0, v1}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;-><init>(Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$1;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    .line 45
    sget v2, Lcom/leaone/btcontrol/main/R$id;->match_cancel:I

    invoke-virtual {p4, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->cancel:Landroid/widget/ImageView;

    .line 46
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->match_value:I

    invoke-virtual {p4, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/chipsea/view/text/CustomTextView;

    iput-object v2, v0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    .line 47
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->match_value_unit:I

    invoke-virtual {p4, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/chipsea/view/text/CustomTextView;

    iput-object v2, v0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->unit:Lcom/chipsea/view/text/CustomTextView;

    .line 48
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->match_role_gridview:I

    invoke-virtual {p4, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/GridView;

    iput-object p4, v0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->roles:Landroid/widget/GridView;

    .line 50
    iget-object p4, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->cancel:Landroid/widget/ImageView;

    invoke-virtual {p4, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 51
    iput-object v1, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->matchMemberAdapter:Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;

    .line 52
    new-instance p4, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;

    invoke-direct {p4, p1, p3, p5}, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Z)V

    iput-object p4, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->matchMemberAdapter:Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;

    .line 53
    iget-object p3, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->roles:Landroid/widget/GridView;

    iget-object p4, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->matchMemberAdapter:Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;

    invoke-virtual {p3, p4}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 54
    iget-object p3, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->roles:Landroid/widget/GridView;

    const/4 p4, 0x3

    invoke-virtual {p3, p4}, Landroid/widget/GridView;->setNumColumns(I)V

    .line 55
    iget-object p3, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->roles:Landroid/widget/GridView;

    const/16 p4, 0xa

    invoke-virtual {p3, p4}, Landroid/widget/GridView;->setVerticalSpacing(I)V

    .line 56
    iget-object p3, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object p4

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result p5

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result p2

    invoke-virtual {p4, p5, v0, p2}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    iget-object p2, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->unit:Lcom/chipsea/view/text/CustomTextView;

    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Ljava/util/List;Z)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;Z)V"
        }
    .end annotation

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    .line 33
    invoke-direct/range {v0 .. v5}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;-><init>(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Ljava/util/List;Lcom/chipsea/code/business/DelayTimer;Z)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_10

    .line 69
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 70
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->checker:Lcom/chipsea/code/business/DelayTimer;

    if-eqz v0, :cond_10

    .line 71
    invoke-virtual {v0}, Lcom/chipsea/code/business/DelayTimer;->cancel()V

    :cond_10
    return-void
.end method

.method public getCount()I
    .registers 2

    .line 106
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->matchMemberAdapter:Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;

    invoke-virtual {v0}, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->getCount()I

    move-result v0

    return v0
.end method

.method public getRole()Lcom/chipsea/mode/RoleInfo;
    .registers 7

    .line 88
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->infos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/high16 v1, 0x40400000    # 3.0f

    const/4 v2, 0x0

    :cond_9
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chipsea/mode/RoleInfo;

    .line 89
    iget-object v4, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->context:Landroid/content/Context;

    invoke-static {v4}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/chipsea/code/db/RoleDataDBUtil;->findLastRoleDataByRoleId(Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v4

    if-eqz v4, :cond_9

    .line 91
    iget-object v5, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->roleDataInfo:Lcom/chipsea/mode/RoleDataInfo;

    invoke-virtual {v5}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v5

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v4

    sub-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v5, v4, v1

    if-gez v5, :cond_9

    move-object v2, v3

    move v1, v4

    goto :goto_9

    :cond_37
    return-object v2
.end method

.method public getRole(I)Lcom/chipsea/mode/RoleInfo;
    .registers 3

    .line 102
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->matchMemberAdapter:Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->getItem(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    return-object p1
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 77
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->dismiss()V

    return-void
.end method

.method public reset(Lcom/chipsea/mode/RoleDataInfo;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->matchMemberAdapter:Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;

    invoke-virtual {v0, p2}, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->reset(Ljava/util/List;)V

    .line 111
    iget-object p2, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result p1

    invoke-virtual {v0, v1, v2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 112
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->unit:Lcom/chipsea/view/text/CustomTextView;

    iget-object p2, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->context:Landroid/content/Context;

    invoke-static {p2}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    return-void
.end method

.method public setOnGridItemClicklisenter(Landroid/widget/AdapterView$OnItemClickListener;)V
    .registers 3

    .line 82
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->mViewHolder:Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog$ViewHolder;->roles:Landroid/widget/GridView;

    invoke-virtual {v0, p1}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method public showDialog()V
    .registers 4

    .line 116
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_12

    .line 117
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->checker:Lcom/chipsea/code/business/DelayTimer;

    if-eqz v0, :cond_d

    const-wide/16 v1, 0x2710

    .line 118
    invoke-virtual {v0, v1, v2}, Lcom/chipsea/code/business/DelayTimer;->check(J)V

    .line 120
    :cond_d
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/widget/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_12
    return-void
.end method
