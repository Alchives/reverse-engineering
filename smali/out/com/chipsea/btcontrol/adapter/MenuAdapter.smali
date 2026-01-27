.class public Lcom/chipsea/btcontrol/adapter/MenuAdapter;
.super Landroid/widget/BaseAdapter;
.source "MenuAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private mInflater:Landroid/view/LayoutInflater;

.field private menuDrawble:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private menuName:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 26
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 27
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 28
    invoke-direct {p0}, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->initList()V

    return-void
.end method

.method private initList()V
    .registers 3

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuName:Ljava/util/List;

    .line 36
    sget v1, Lcom/leaone/btcontrol/main/R$string;->menuWeightDynamic:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuName:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->menuFamily:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuName:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->settingDevice:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 39
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuName:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$string;->menuSetting:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuDrawble:Ljava/util/List;

    .line 42
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->menu_trend:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuDrawble:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->menu_family:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuDrawble:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->menu_dym:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 45
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuDrawble:Ljava/util/List;

    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->menu_setting:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuName:Ljava/util/List;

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

    .line 55
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuName:Ljava/util/List;

    if-nez v0, :cond_7

    const-string p1, ""

    goto :goto_d

    :cond_7
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/Serializable;

    :goto_d
    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 8

    if-nez p2, :cond_33

    .line 68
    new-instance p2, Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;-><init>(Lcom/chipsea/btcontrol/adapter/MenuAdapter;Lcom/chipsea/btcontrol/adapter/MenuAdapter$1;)V

    .line 69
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Lcom/leaone/btcontrol/main/R$layout;->item_menu:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 70
    sget v0, Lcom/leaone/btcontrol/main/R$id;->menu_head_image:I

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;->headImage:Landroid/widget/ImageView;

    .line 71
    sget v0, Lcom/leaone/btcontrol/main/R$id;->menu_head_name:I

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/text/CustomTextView;

    iput-object v0, p2, Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;->headName:Lcom/chipsea/view/text/CustomTextView;

    .line 72
    sget v0, Lcom/leaone/btcontrol/main/R$id;->menu_server_flag:I

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;->statePoint:Landroid/widget/ImageView;

    .line 73
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_3c

    .line 75
    :cond_33
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;

    move-object v3, p3

    move-object p3, p2

    move-object p2, v3

    .line 78
    :goto_3c
    iget-object v0, p2, Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;->headImage:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuDrawble:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 79
    iget-object p2, p2, Lcom/chipsea/btcontrol/adapter/MenuAdapter$ViewHolder;->headName:Lcom/chipsea/view/text/CustomTextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/MenuAdapter;->menuName:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(I)V

    return-object p3
.end method
