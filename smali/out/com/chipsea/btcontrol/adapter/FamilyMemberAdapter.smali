.class public Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;
.super Landroid/widget/BaseAdapter;
.source "FamilyMemberAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private addRole:Lcom/chipsea/mode/RoleInfo;

.field private id:I

.field private isDeleteable:Z

.field private mContext:Landroid/content/Context;

.field private mHeight:I

.field private mRoleInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;III)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;III)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mContext:Landroid/content/Context;

    .line 33
    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    .line 34
    iput p3, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mWidth:I

    .line 35
    iput p4, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mHeight:I

    .line 36
    new-instance p2, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {p2}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->addRole:Lcom/chipsea/mode/RoleInfo;

    .line 37
    sget p3, Lcom/leaone/btcontrol/main/R$string;->addNewRole:I

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    .line 38
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->addRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 39
    iput p5, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->id:I

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_a
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 79
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    goto :goto_c

    :cond_6
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    :goto_c
    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 9

    if-nez p2, :cond_42

    .line 91
    new-instance p2, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$1;)V

    .line 92
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$layout;->item_family_member_view:I

    invoke-virtual {v0, v1, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    .line 94
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    iget v1, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mWidth:I

    iget v2, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mHeight:I

    invoke-direct {v0, v1, v2}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    sget v0, Lcom/leaone/btcontrol/main/R$id;->member_head_image:I

    .line 96
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/CircleImageView;

    iput-object v0, p2, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;->head:Lcom/chipsea/view/CircleImageView;

    .line 97
    sget v0, Lcom/leaone/btcontrol/main/R$id;->member_name:I

    .line 98
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p2, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;->name:Lcom/chipsea/view/text/CustomTextView;

    .line 99
    sget v0, Lcom/leaone/btcontrol/main/R$id;->member_delete:I

    .line 100
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;->delete:Landroid/widget/ImageView;

    .line 101
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_4b

    .line 103
    :cond_42
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;

    move-object v4, p3

    move-object p3, p2

    move-object p2, v4

    .line 105
    :goto_4b
    iget-object v0, p2, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;->name:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x4

    if-eq p1, v0, :cond_a1

    .line 107
    iget-object v0, p2, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;->head:Lcom/chipsea/view/CircleImageView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/leaone/btcontrol/main/R$mipmap;->default_head_image:I

    invoke-static {v0, v2, v3}, Lcom/chipsea/code/business/ImageBusiness;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 108
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->isDeleteable:Z

    if-eqz v0, :cond_9b

    .line 109
    iget v0, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->id:I

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result p1

    if-ne v0, p1, :cond_94

    .line 110
    iget-object p1, p2, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;->delete:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_ad

    .line 112
    :cond_94
    iget-object p1, p2, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;->delete:Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_ad

    .line 115
    :cond_9b
    iget-object p1, p2, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;->delete:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_ad

    .line 118
    :cond_a1
    iget-object p1, p2, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;->delete:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 119
    iget-object p1, p2, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter$ViewHolder;->head:Lcom/chipsea/view/CircleImageView;

    sget p2, Lcom/leaone/btcontrol/main/R$mipmap;->role_add:I

    invoke-virtual {p1, p2}, Lcom/chipsea/view/CircleImageView;->setImageResource(I)V

    :goto_ad
    return-object p3
.end method

.method public isDeleteable()Z
    .registers 2

    .line 59
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->isDeleteable:Z

    return v0
.end method

.method public setDeleleable(Z)V
    .registers 2

    .line 68
    iput-boolean p1, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->isDeleteable:Z

    .line 69
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public updata(Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    .line 48
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    .line 49
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->addRole:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 50
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/adapter/FamilyMemberAdapter;->setDeleleable(Z)V

    return-void
.end method
