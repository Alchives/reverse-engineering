.class public Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;
.super Landroid/widget/BaseAdapter;
.source "AboutMeAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

.field private l:Lcom/chipsea/code/listener/OnChangedListener;

.field private mDrawable:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mInflater:Landroid/view/LayoutInflater;

.field private mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

.field private name:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private roleInfo:Lcom/chipsea/mode/RoleInfo;

.field private values:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/chipsea/mode/RoleInfo;)V
    .registers 3

    .line 39
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->context:Landroid/content/Context;

    .line 41
    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 42
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    .line 43
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 44
    invoke-direct {p0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->init()V

    .line 45
    invoke-direct {p0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->upRole()V

    return-void
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)[Ljava/lang/String;
    .registers 1

    .line 27
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)Lcom/chipsea/code/listener/OnChangedListener;
    .registers 1

    .line 27
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->l:Lcom/chipsea/code/listener/OnChangedListener;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;
    .registers 1

    .line 27
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    return-object p0
.end method

.method private init()V
    .registers 3

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->name:Ljava/util/List;

    .line 50
    sget v1, Lcom/leaone/btcontrol/main/R$string;->aboutHead:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->name:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->aboutNickname:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->name:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->aboutSex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->name:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->aboutBirthday:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->name:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->aboutHeight:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->name:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->aboutWeightGoal:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mDrawable:Ljava/util/List;

    .line 57
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->about_head:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mDrawable:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->about_nickname:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mDrawable:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->about_sex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mDrawable:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->about_birthday:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mDrawable:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->about_height:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mDrawable:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->about_goal:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private upRole()V
    .registers 6

    .line 66
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    if-eqz v0, :cond_9

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    .line 67
    iput-object v1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    .line 68
    :cond_9
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    .line 69
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 70
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 71
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 72
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    const/4 v1, 0x4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 73
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    const/4 v1, 0x5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v4}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 84
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->name:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_a
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 89
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->name:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    goto :goto_c

    :cond_6
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    :goto_c
    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 8

    const/4 v0, 0x0

    if-nez p2, :cond_79

    .line 101
    new-instance p2, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {p2, p0, v1}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;)V

    iput-object p2, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    .line 102
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Lcom/leaone/btcontrol/main/R$layout;->item_about_me:I

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 103
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->about_head_image:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->head:Landroid/widget/ImageView;

    .line 104
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->about_head:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/CircleImageView;

    iput-object v1, p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->headImage:Lcom/chipsea/view/CircleImageView;

    .line 105
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->about_arrow:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->arrow:Landroid/widget/ImageView;

    .line 106
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->about_head_name:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->name:Lcom/chipsea/view/text/CustomTextView;

    .line 107
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->about_head_value:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    .line 109
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->man_woman_ll:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->manWomanLl:Landroid/widget/LinearLayout;

    .line 110
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->man_iv:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->manIv:Landroid/widget/ImageView;

    .line 111
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/main/R$id;->woman_iv:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->womanIv:Landroid/widget/ImageView;

    .line 112
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_81

    .line 114
    :cond_79
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iput-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    .line 116
    :goto_81
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->head:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mDrawable:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 117
    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p3, p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->name:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->name:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    const/4 p3, 0x4

    if-nez p1, :cond_d5

    .line 119
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->manWomanLl:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 120
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, p3}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    .line 121
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->headImage:Lcom/chipsea/view/CircleImageView;

    invoke-virtual {p1, v0}, Lcom/chipsea/view/CircleImageView;->setVisibility(I)V

    .line 122
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->arrow:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 123
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->headImage:Lcom/chipsea/view/CircleImageView;

    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    aget-object p3, p3, v0

    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->default_head_image:I

    invoke-static {p1, p3, v0}, Lcom/chipsea/code/business/ImageBusiness;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V

    goto/16 :goto_1e3

    :cond_d5
    const/4 v1, 0x2

    if-ne p1, v1, :cond_126

    .line 126
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->arrow:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 127
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, p3}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    .line 128
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->headImage:Lcom/chipsea/view/CircleImageView;

    invoke-virtual {p1, p3}, Lcom/chipsea/view/CircleImageView;->setVisibility(I)V

    .line 129
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->manWomanLl:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 131
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p3, "\u7537"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/16 p3, 0x8

    if-eqz p1, :cond_116

    .line 132
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->manIv:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 133
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->womanIv:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_1e3

    .line 135
    :cond_116
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->manIv:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 136
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->womanIv:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_1e3

    .line 140
    :cond_126
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setVisibility(I)V

    .line 141
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->manWomanLl:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 142
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->headImage:Lcom/chipsea/view/CircleImageView;

    invoke-virtual {v1, p3}, Lcom/chipsea/view/CircleImageView;->setVisibility(I)V

    .line 143
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->arrow:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 144
    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    aget-object v2, v1, p1

    const-string v3, ""

    if-nez v2, :cond_14c

    move-object v1, v3

    goto :goto_14e

    :cond_14c
    aget-object v1, v1, p1

    :goto_14e
    const/4 v2, 0x1

    if-ne p1, p3, :cond_1a8

    .line 146
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/PrefsUtil;->getIntLengthUnit()I

    move-result p1

    const/16 v1, 0x579

    if-ne p1, v1, :cond_18f

    .line 148
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    aget-object p3, v1, p3

    invoke-static {p3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p3

    invoke-virtual {p1, p3}, Lcom/chipsea/code/util/StandardUtil;->ExchangeUnitCmToFeetAndInch(F)[I

    move-result-object p1

    .line 149
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    aget v0, p1, v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\'"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    aget p1, p1, v2

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\""

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1a6

    .line 151
    :cond_18f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    aget-object p3, v0, p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " cm"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1a6
    move-object v1, p1

    goto :goto_1dc

    :cond_1a8
    const/4 p3, 0x5

    if-ne p1, p3, :cond_1dc

    .line 154
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->values:[Ljava/lang/String;

    aget-object p3, v1, p3

    invoke-static {p3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p3

    invoke-virtual {v0, p3, v3, v2}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p3, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->context:Landroid/content/Context;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->mStandardUtil:Lcom/chipsea/code/util/StandardUtil;

    invoke-virtual {v0}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 156
    :cond_1dc
    :goto_1dc
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {p1, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    :goto_1e3
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->manWomanLl:Landroid/widget/LinearLayout;

    new-instance p3, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;

    invoke-direct {p3, p0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$1;-><init>(Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;)V

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method

.method public setHeadImage(Ljava/lang/String;)V
    .registers 4

    .line 183
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->holder:Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;

    if-eqz v0, :cond_e

    .line 185
    iget-object v0, v0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter$ViewHolder;->headImage:Lcom/chipsea/view/CircleImageView;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->default_head_image:I

    invoke-static {v0, p1, v1}, Lcom/chipsea/code/business/ImageBusiness;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 186
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->notifyDataSetChanged()V

    :cond_e
    return-void
.end method

.method public setOnChangedListener(Lcom/chipsea/code/listener/OnChangedListener;)V
    .registers 2

    .line 191
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->l:Lcom/chipsea/code/listener/OnChangedListener;

    return-void
.end method

.method public updata(Lcom/chipsea/mode/RoleInfo;)V
    .registers 2

    .line 77
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->roleInfo:Lcom/chipsea/mode/RoleInfo;

    .line 78
    invoke-direct {p0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->upRole()V

    .line 79
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/adapter/AboutMeAdapter;->notifyDataSetChanged()V

    return-void
.end method
