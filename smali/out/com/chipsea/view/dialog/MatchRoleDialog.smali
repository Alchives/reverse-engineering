.class public Lcom/chipsea/view/dialog/MatchRoleDialog;
.super Lcom/chipsea/view/dialog/BaseDialog;
.source "MatchRoleDialog.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;
    }
.end annotation


# instance fields
.field autoCloseRunable:Ljava/lang/Runnable;

.field private dialogCloselisenter:Lcom/chipsea/code/listener/OnDialogCloselisenter;

.field private itemClicklisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

.field private mHandler:Landroid/os/Handler;

.field private mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

.field private matchMemberAdapter:Lcom/chipsea/view/adapter/MatchMemberAdapter;

.field private roleInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;FLjava/lang/String;BIIZ)V
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;F",
            "Ljava/lang/String;",
            "BIIZ)V"
        }
    .end annotation

    move-object v0, p0

    move-object v7, p1

    .line 47
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    .line 31
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mHandler:Landroid/os/Handler;

    .line 76
    new-instance v1, Lcom/chipsea/view/dialog/MatchRoleDialog$1;

    invoke-direct {v1, p0}, Lcom/chipsea/view/dialog/MatchRoleDialog$1;-><init>(Lcom/chipsea/view/dialog/MatchRoleDialog;)V

    iput-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->autoCloseRunable:Ljava/lang/Runnable;

    move-object v1, p2

    .line 48
    iput-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->roleInfos:Ljava/util/ArrayList;

    .line 49
    new-instance v1, Landroid/app/Dialog;

    sget v2, Lcom/leaone/btcontrol/view_library/R$style;->dialog_style:I

    invoke-direct {v1, p1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    .line 50
    iget-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, p0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 51
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/leaone/btcontrol/view_library/R$layout;->item_role_match:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 52
    iget-object v2, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    move v5, p6

    move/from16 v6, p7

    invoke-direct {v4, p6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v4}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    new-instance v2, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    invoke-direct {v2, p0, v3}, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;-><init>(Lcom/chipsea/view/dialog/MatchRoleDialog;Lcom/chipsea/view/dialog/MatchRoleDialog$1;)V

    iput-object v2, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    .line 55
    sget v4, Lcom/leaone/btcontrol/view_library/R$id;->match_cancel:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    iput-object v4, v2, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;->cancel:Landroid/widget/ImageView;

    .line 56
    iget-object v2, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    sget v4, Lcom/leaone/btcontrol/view_library/R$id;->match_value:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/chipsea/view/text/CustomTextView;

    iput-object v4, v2, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    .line 57
    iget-object v2, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    sget v4, Lcom/leaone/btcontrol/view_library/R$id;->match_value_unit:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/chipsea/view/text/CustomTextView;

    iput-object v4, v2, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;->unit:Lcom/chipsea/view/text/CustomTextView;

    .line 58
    iget-object v2, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    sget v4, Lcom/leaone/btcontrol/view_library/R$id;->match_role_gridview:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/GridView;

    iput-object v1, v2, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;->roles:Landroid/widget/GridView;

    .line 60
    iget-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;->roles:Landroid/widget/GridView;

    invoke-virtual {v1, p0}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 61
    iget-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;->cancel:Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    iput-object v3, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->matchMemberAdapter:Lcom/chipsea/view/adapter/MatchMemberAdapter;

    .line 63
    new-instance v8, Lcom/chipsea/view/adapter/MatchMemberAdapter;

    iget-object v3, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->roleInfos:Ljava/util/ArrayList;

    const/high16 v1, 0x42480000    # 50.0f

    invoke-static {p1, v1}, Lcom/chipsea/code/util/ImageUtil;->dip2px(Landroid/content/Context;F)I

    move-result v4

    const/high16 v1, 0x42b40000    # 90.0f

    invoke-static {p1, v1}, Lcom/chipsea/code/util/ImageUtil;->dip2px(Landroid/content/Context;F)I

    move-result v5

    move-object v1, v8

    move-object v2, p1

    move/from16 v6, p8

    invoke-direct/range {v1 .. v6}, Lcom/chipsea/view/adapter/MatchMemberAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;IIZ)V

    iput-object v8, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->matchMemberAdapter:Lcom/chipsea/view/adapter/MatchMemberAdapter;

    .line 64
    iget-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;->roles:Landroid/widget/GridView;

    iget-object v2, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->matchMemberAdapter:Lcom/chipsea/view/adapter/MatchMemberAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 65
    iget-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;->roles:Landroid/widget/GridView;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setNumColumns(I)V

    .line 66
    iget-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;->roles:Landroid/widget/GridView;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setVerticalSpacing(I)V

    .line 68
    iget-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual {v2, p3, p4, p5}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    iget-object v1, v0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mViewHolder:Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/MatchRoleDialog$ViewHolder;->unit:Lcom/chipsea/view/text/CustomTextView;

    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/view/dialog/MatchRoleDialog;)Lcom/chipsea/code/listener/OnDialogCloselisenter;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialogCloselisenter:Lcom/chipsea/code/listener/OnDialogCloselisenter;

    return-object p0
.end method


# virtual methods
.method public dismiss()V
    .registers 3

    .line 88
    iget-object v0, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->autoCloseRunable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 89
    iget-object v0, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_10

    .line 90
    iget-object v0, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_10
    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 2

    .line 35
    iget-object p1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialogCloselisenter:Lcom/chipsea/code/listener/OnDialogCloselisenter;

    if-eqz p1, :cond_7

    .line 36
    invoke-interface {p1}, Lcom/chipsea/code/listener/OnDialogCloselisenter;->onDialogClose()V

    :cond_7
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 95
    iget-object p1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->autoCloseRunable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 96
    iget-object p1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 97
    iget-object p1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialogCloselisenter:Lcom/chipsea/code/listener/OnDialogCloselisenter;

    if-eqz p1, :cond_13

    .line 98
    invoke-interface {p1}, Lcom/chipsea/code/listener/OnDialogCloselisenter;->onDialogClose()V

    :cond_13
    return-void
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

    .line 103
    iget-object p1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->autoCloseRunable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 104
    iget-object p1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->itemClicklisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

    if-eqz p1, :cond_16

    .line 105
    iget-object p2, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->roleInfos:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chipsea/mode/RoleInfo;

    invoke-interface {p1, p2, p3}, Lcom/chipsea/code/listener/OnGridItemClicklisenter;->onItemClick(Lcom/chipsea/mode/RoleInfo;I)V

    .line 107
    :cond_16
    iget-object p1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method public setDelayAutoClose(I)V
    .registers 6

    .line 73
    iget-object v0, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->autoCloseRunable:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public setDialogCloselisenter(Lcom/chipsea/code/listener/OnDialogCloselisenter;)V
    .registers 2

    .line 115
    iput-object p1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialogCloselisenter:Lcom/chipsea/code/listener/OnDialogCloselisenter;

    return-void
.end method

.method public setOnGridItemClicklisenter(Lcom/chipsea/code/listener/OnGridItemClicklisenter;)V
    .registers 2

    .line 111
    iput-object p1, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->itemClicklisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

    return-void
.end method

.method public showDialog()V
    .registers 2

    .line 119
    iget-object v0, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_9

    .line 120
    iget-object v0, p0, Lcom/chipsea/view/dialog/MatchRoleDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_9
    return-void
.end method
