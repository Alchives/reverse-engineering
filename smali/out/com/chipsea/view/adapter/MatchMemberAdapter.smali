.class public Lcom/chipsea/view/adapter/MatchMemberAdapter;
.super Landroid/widget/BaseAdapter;
.source "MatchMemberAdapter.java"


# instance fields
.field private isAdd:Z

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
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;IIZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;IIZ)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 30
    iput-boolean p5, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->isAdd:Z

    .line 31
    iput-object p1, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    .line 32
    iput-object p2, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    if-eqz p5, :cond_13

    .line 34
    new-instance p1, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {p1}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 36
    :cond_13
    iput p3, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mWidth:I

    .line 37
    iput p4, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mHeight:I

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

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

    .line 47
    iget-object v0, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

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

    .line 58
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 59
    new-instance p3, Landroid/widget/AbsListView$LayoutParams;

    iget v0, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mWidth:I

    iget v1, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mHeight:I

    invoke-direct {p3, v0, v1}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p3, 0x1

    .line 60
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x11

    .line 61
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 63
    new-instance v1, Lcom/chipsea/view/text/CustomTextView;

    iget-object v2, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/chipsea/view/text/CustomTextView;-><init>(Landroid/content/Context;)V

    .line 64
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    iget-object v2, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/leaone/btcontrol/view_library/R$color;->black:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setTextColor(I)V

    const/16 v2, 0x16

    .line 70
    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    const/4 v2, 0x2

    .line 71
    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(I)V

    const/4 v2, 0x0

    const/16 v3, 0x10

    .line 72
    invoke-virtual {v1, v2, v3, v2, v2}, Lcom/chipsea/view/text/CustomTextView;->setPadding(IIII)V

    .line 73
    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setGravity(I)V

    .line 74
    new-instance v0, Lcom/chipsea/view/CircleImageView;

    iget-object v2, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/chipsea/view/CircleImageView;-><init>(Landroid/content/Context;)V

    .line 75
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v3, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mWidth:I

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Lcom/chipsea/view/CircleImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    iget-boolean v2, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->isAdd:Z

    if-eqz v2, :cond_76

    iget-object v2, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, p3

    if-ne p1, v2, :cond_76

    .line 77
    sget p1, Lcom/leaone/btcontrol/view_library/R$string;->reportNewRole:I

    invoke-virtual {v1, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 78
    sget p1, Lcom/leaone/btcontrol/view_library/R$mipmap;->role_add:I

    invoke-virtual {v0, p1}, Lcom/chipsea/view/CircleImageView;->setImageResource(I)V

    goto :goto_bc

    :cond_76
    const/4 p3, 0x5

    .line 80
    invoke-virtual {v0, p3}, Lcom/chipsea/view/CircleImageView;->setBorderWidth(I)V

    .line 81
    iget-object p3, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v2, Lcom/leaone/btcontrol/view_library/R$color;->borderColor:I

    invoke-virtual {p3, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    invoke-virtual {v0, p3}, Lcom/chipsea/view/CircleImageView;->setBorderColor(I)V

    .line 82
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v2, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    iget-object p3, p0, Lcom/chipsea/view/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/ArrayList;

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object p1

    sget p3, Lcom/leaone/btcontrol/view_library/R$mipmap;->default_head_image:I

    invoke-static {v0, p1, p3}, Lcom/chipsea/code/business/ImageBusiness;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 85
    :goto_bc
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p2
.end method
