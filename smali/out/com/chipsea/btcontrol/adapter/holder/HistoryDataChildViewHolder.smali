.class public Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;
.super Lcom/chipsea/view/complexlistview/BaseHolder;
.source "HistoryDataChildViewHolder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chipsea/view/complexlistview/BaseHolder<",
        "Lcom/chipsea/btcontrol/helper/RoleDataItemParam;",
        ">;"
    }
.end annotation


# instance fields
.field childLL:Landroid/widget/LinearLayout;

.field icon:Landroid/widget/ImageView;

.field name:Landroid/widget/TextView;

.field private noWindowsDilog:Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;

.field private postion:I

.field standard:Landroid/widget/TextView;

.field value:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;II)V
    .registers 7

    .line 41
    invoke-direct {p0, p1}, Lcom/chipsea/view/complexlistview/BaseHolder;-><init>(Landroid/view/View;)V

    .line 42
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_history_data_child_ll:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->childLL:Landroid/widget/LinearLayout;

    .line 43
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_history_data_child_name:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->name:Landroid/widget/TextView;

    .line 44
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_history_data_child_value:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->value:Landroid/widget/TextView;

    .line 45
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_history_data_child_standard:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->standard:Landroid/widget/TextView;

    .line 46
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    sget v0, Lcom/leaone/btcontrol/main/R$id;->item_history_data_child_icon:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->icon:Landroid/widget/ImageView;

    .line 47
    iput p3, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->postion:I

    .line 49
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 p3, 0x2

    new-array p3, p3, [Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->name:Landroid/widget/TextView;

    const/4 v1, 0x0

    aput-object v0, p3, v1

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->standard:Landroid/widget/TextView;

    const/4 v2, 0x1

    aput-object v0, p3, v2

    invoke-static {p1, p3}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setTextTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    .line 50
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    new-array p3, v2, [Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->value:Landroid/widget/TextView;

    aput-object v0, p3, v1

    invoke-static {p1, p3}, Lcom/chipsea/btcontrol/newversion/utils/FontUtils;->setNumTypeFace(Landroid/content/Context;[Landroid/widget/TextView;)V

    .line 51
    iget-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 52
    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 53
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup;II)V
    .registers 7

    .line 37
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$layout;->item_history_data_child:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;-><init>(Landroid/view/View;II)V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;)Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->noWindowsDilog:Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;

    return-object p0
.end method

.method static synthetic access$002(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;)Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;
    .registers 2

    .line 28
    iput-object p1, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->noWindowsDilog:Lcom/chipsea/btcontrol/newversion/view/widget/NoWindowsDilog;

    return-object p1
.end method

.method static synthetic access$100(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;)I
    .registers 1

    .line 28
    iget p0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->postion:I

    return p0
.end method


# virtual methods
.method public refreshData(Lcom/chipsea/btcontrol/helper/RoleDataItemParam;I)V
    .registers 5

    .line 58
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getIcon()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 59
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->name:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getValue()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_34

    .line 63
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->value:Landroid/widget/TextView;

    const/high16 v0, 0x41b00000    # 22.0f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_3b

    .line 65
    :cond_34
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->value:Landroid/widget/TextView;

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 68
    :goto_3b
    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getValue()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_90

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getStandardColor()I

    move-result p2

    if-nez p2, :cond_5c

    goto :goto_90

    .line 71
    :cond_5c
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->standard:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 72
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->standard:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getStandardName()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(I)V

    .line 73
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 74
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getStandardColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v0, 0x42480000    # 50.0f

    .line 75
    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 76
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->standard:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_96

    .line 69
    :cond_90
    :goto_90
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->standard:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 79
    :goto_96
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->value:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->childLL:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x11

    .line 81
    iput v0, p2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 82
    iget-object v0, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->childLL:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    iget-object p2, p0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->itemView:Landroid/view/View;

    new-instance v0, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;

    invoke-direct {v0, p0, p1}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder$1;-><init>(Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;Lcom/chipsea/btcontrol/helper/RoleDataItemParam;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic refreshData(Ljava/lang/Object;I)V
    .registers 3

    .line 28
    check-cast p1, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-virtual {p0, p1, p2}, Lcom/chipsea/btcontrol/adapter/holder/HistoryDataChildViewHolder;->refreshData(Lcom/chipsea/btcontrol/helper/RoleDataItemParam;I)V

    return-void
.end method
