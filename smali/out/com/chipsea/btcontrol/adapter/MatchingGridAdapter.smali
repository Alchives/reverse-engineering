.class public Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;
.super Landroid/widget/BaseAdapter;
.source "MatchingGridAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mRoleInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->mContext:Landroid/content/Context;

    .line 24
    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->mRoleInfos:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 34
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->mRoleInfos:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    :goto_c
    return v0
.end method

.method public getItem(I)Lcom/chipsea/mode/RoleInfo;
    .registers 3

    .line 39
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->mRoleInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .registers 2

    .line 18
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->getItem(I)Lcom/chipsea/mode/RoleInfo;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 8

    if-nez p2, :cond_2f

    .line 51
    new-instance p2, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$1;)V

    .line 52
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$layout;->matching_grid_item:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 53
    sget v0, Lcom/leaone/btcontrol/main/R$id;->nameText:I

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p2, v0}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;->access$102(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 54
    sget v0, Lcom/leaone/btcontrol/main/R$id;->headImg:I

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/CircleImageView;

    invoke-static {p2, v0}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;->access$202(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;Lcom/chipsea/view/CircleImageView;)Lcom/chipsea/view/CircleImageView;

    .line 55
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_38

    .line 57
    :cond_2f
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;

    move-object v3, p3

    move-object p3, p2

    move-object p2, v3

    .line 59
    :goto_38
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_53

    .line 60
    invoke-static {p2}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;->access$100(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportNewRole:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 61
    invoke-static {p2}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;->access$200(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;)Lcom/chipsea/view/CircleImageView;

    move-result-object p1

    sget p2, Lcom/leaone/btcontrol/main/R$mipmap;->role_add:I

    invoke-virtual {p1, p2}, Lcom/chipsea/view/CircleImageView;->setImageResource(I)V

    goto :goto_7a

    .line 63
    :cond_53
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->mRoleInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    .line 64
    invoke-static {p2}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;->access$100(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    new-instance v0, Lcom/chipsea/code/business/ImageBusiness;

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/chipsea/code/business/ImageBusiness;-><init>(Landroid/content/Context;)V

    invoke-static {p2}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;->access$200(Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter$ViewHolder;)Lcom/chipsea/view/CircleImageView;

    move-result-object p2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->default_head_image:I

    invoke-static {p2, p1, v0}, Lcom/chipsea/code/business/ImageBusiness;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V

    :goto_7a
    return-object p3
.end method

.method public update(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    .line 28
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->mRoleInfos:Ljava/util/List;

    .line 29
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/adapter/MatchingGridAdapter;->notifyDataSetChanged()V

    return-void
.end method
