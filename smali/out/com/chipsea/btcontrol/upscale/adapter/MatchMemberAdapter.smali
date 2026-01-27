.class public Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;
.super Landroid/widget/BaseAdapter;
.source "MatchMemberAdapter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MatchMemberAdapter"


# instance fields
.field private isAdd:Z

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

.field private size:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;Z)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 33
    iput-boolean p3, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->isAdd:Z

    .line 34
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    .line 35
    iput-object p2, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    .line 36
    invoke-direct {p0}, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->getSize()I

    if-eqz p3, :cond_14

    .line 38
    iget-object p1, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_14
    return-void
.end method

.method private getSize()I
    .registers 4

    .line 111
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 112
    iget-object v1, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 113
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 114
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 v1, v1, 0x3

    int-to-float v1, v1

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x42200000    # 40.0f

    mul-float v0, v0, v2

    sub-float/2addr v1, v0

    float-to-int v0, v1

    iput v0, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->size:I

    return v0
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_a
    return v0
.end method

.method public getItem(I)Lcom/chipsea/mode/RoleInfo;
    .registers 3

    .line 57
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .registers 2

    .line 25
    invoke-virtual {p0, p1}, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->getItem(I)Lcom/chipsea/mode/RoleInfo;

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

    .line 68
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 69
    new-instance p3, Landroid/widget/AbsListView$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p3, v0, v0}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p3, 0x11

    .line 71
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v0, 0x1

    .line 72
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 74
    new-instance v1, Lcom/chipsea/view/text/CustomTextView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/chipsea/view/text/CustomTextView;-><init>(Landroid/content/Context;)V

    .line 75
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    invoke-virtual {v1}, Lcom/chipsea/view/text/CustomTextView;->setSingleLine()V

    .line 79
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 80
    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/leaone/btcontrol/main/R$color;->black:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setTextColor(I)V

    const/16 v2, 0x1c

    .line 81
    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    const/4 v2, 0x2

    .line 82
    invoke-virtual {v1, v2}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(I)V

    const/4 v2, 0x0

    const/16 v3, 0x10

    .line 83
    invoke-virtual {v1, v2, v3, v2, v2}, Lcom/chipsea/view/text/CustomTextView;->setPadding(IIII)V

    .line 84
    invoke-virtual {v1, p3}, Lcom/chipsea/view/text/CustomTextView;->setGravity(I)V

    .line 86
    new-instance p3, Lcom/chipsea/view/CircleImageView;

    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p3, v2}, Lcom/chipsea/view/CircleImageView;-><init>(Landroid/content/Context;)V

    .line 87
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v3, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->size:I

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v2}, Lcom/chipsea/view/CircleImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    iget-boolean v2, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->isAdd:Z

    if-eqz v2, :cond_7c

    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v0

    if-ne p1, v2, :cond_7c

    .line 89
    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportNewRole:I

    invoke-virtual {v1, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    .line 90
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->role_add:I

    invoke-virtual {p3, p1}, Lcom/chipsea/view/CircleImageView;->setImageResource(I)V

    goto/16 :goto_10a

    :cond_7c
    const/4 v2, 0x5

    .line 92
    invoke-virtual {p3, v2}, Lcom/chipsea/view/CircleImageView;->setBorderWidth(I)V

    .line 93
    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/leaone/btcontrol/main/R$color;->borderColor:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {p3, v2}, Lcom/chipsea/view/CircleImageView;->setBorderColor(I)V

    .line 94
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "++mRoleInfos.size()++"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "++position+++"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MatchMemberAdapter"

    invoke-static {v3, v2}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_f4

    if-ltz p1, :cond_f4

    .line 96
    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v0

    if-gt p1, v2, :cond_f4

    .line 97
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_f4

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    :cond_f4
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->default_head_image:I

    invoke-virtual {p3, v0}, Lcom/chipsea/view/CircleImageView;->setBackgroundResource(I)V

    .line 103
    iget-object v0, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->default_head_image:I

    invoke-static {p3, p1, v0}, Lcom/chipsea/code/business/ImageBusiness;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 105
    :goto_10a
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p2
.end method

.method public reset(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chipsea/mode/RoleInfo;",
            ">;)V"
        }
    .end annotation

    .line 43
    iput-object p1, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->mRoleInfos:Ljava/util/List;

    .line 44
    iget-boolean v0, p0, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->isAdd:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    .line 45
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    :cond_a
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/upscale/adapter/MatchMemberAdapter;->notifyDataSetChanged()V

    return-void
.end method
