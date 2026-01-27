.class public Lcom/chipsea/view/dialog/RoleGridDialog;
.super Lcom/chipsea/view/dialog/BaseDialog;
.source "RoleGridDialog.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private itemClicklisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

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
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;II)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;II)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    .line 26
    iput-object p2, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->roleInfos:Ljava/util/ArrayList;

    .line 27
    new-instance v0, Landroid/app/Dialog;

    sget v1, Lcom/leaone/btcontrol/view_library/R$style;->dialog_style:I

    invoke-direct {v0, p1, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->dialog:Landroid/app/Dialog;

    .line 28
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$layout;->item_role_gridview:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 29
    iget-object v1, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->dialog:Landroid/app/Dialog;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 30
    sget p3, Lcom/leaone/btcontrol/view_library/R$id;->role_gridview:I

    invoke-virtual {v0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/GridView;

    .line 31
    sget p4, Lcom/leaone/btcontrol/view_library/R$id;->role_cancel:I

    invoke-virtual {v0, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/ImageView;

    .line 32
    new-instance v6, Lcom/chipsea/view/adapter/MatchMemberAdapter;

    const/high16 v0, 0x42480000    # 50.0f

    invoke-static {p1, v0}, Lcom/chipsea/code/util/ImageUtil;->dip2px(Landroid/content/Context;F)I

    move-result v3

    const/high16 v0, 0x42b40000    # 90.0f

    invoke-static {p1, v0}, Lcom/chipsea/code/util/ImageUtil;->dip2px(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/chipsea/view/adapter/MatchMemberAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;IIZ)V

    invoke-virtual {p3, v6}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    const/4 p1, 0x4

    .line 33
    invoke-virtual {p3, p1}, Landroid/widget/GridView;->setNumColumns(I)V

    const/16 p1, 0xa

    .line 34
    invoke-virtual {p3, p1}, Landroid/widget/GridView;->setVerticalSpacing(I)V

    .line 35
    invoke-virtual {p3, p0}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 36
    invoke-virtual {p4, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_9

    .line 41
    iget-object v0, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_9
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 46
    iget-object p1, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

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

    .line 50
    iget-object p1, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->itemClicklisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

    if-eqz p1, :cond_f

    .line 51
    iget-object p2, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->roleInfos:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chipsea/mode/RoleInfo;

    invoke-interface {p1, p2, p3}, Lcom/chipsea/code/listener/OnGridItemClicklisenter;->onItemClick(Lcom/chipsea/mode/RoleInfo;I)V

    .line 53
    :cond_f
    iget-object p1, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method public setOnGridItemClicklisenter(Lcom/chipsea/code/listener/OnGridItemClicklisenter;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->itemClicklisenter:Lcom/chipsea/code/listener/OnGridItemClicklisenter;

    return-void
.end method

.method public showDialog()V
    .registers 2

    .line 61
    iget-object v0, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_9

    .line 62
    iget-object v0, p0, Lcom/chipsea/view/dialog/RoleGridDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_9
    return-void
.end method
