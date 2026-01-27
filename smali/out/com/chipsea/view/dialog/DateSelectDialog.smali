.class public Lcom/chipsea/view/dialog/DateSelectDialog;
.super Lcom/chipsea/view/dialog/BasePopudialog;
.source "DateSelectDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;
    }
.end annotation


# instance fields
.field private day:Ljava/lang/String;

.field private dayAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private mContext:Landroid/content/Context;

.field private mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

.field private month:Ljava/lang/String;

.field private monthAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private rootView:Landroid/view/View;

.field private year:Ljava/lang/String;

.field private yearAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 34
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 38
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;-><init>(Landroid/content/Context;)V

    .line 39
    iput-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mContext:Landroid/content/Context;

    .line 40
    invoke-static {p2}, Lcom/chipsea/code/util/TimeUtil;->getDate(Ljava/lang/String;)[I

    move-result-object p1

    .line 41
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    aget v0, p1, v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->day:Ljava/lang/String;

    .line 42
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x1

    aget v2, p1, v1

    add-int/2addr v2, v1

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    .line 43
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x2

    aget p1, p1, v1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->year:Ljava/lang/String;

    .line 44
    invoke-direct {p0}, Lcom/chipsea/view/dialog/DateSelectDialog;->initRootView()V

    return-void
.end method

.method private initRootView()V
    .registers 7

    .line 48
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$layout;->item_date_select_view:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->rootView:Landroid/view/View;

    .line 50
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/DateSelectDialog;->setContentView(Landroid/view/View;)V

    const/4 v0, -0x1

    .line 51
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/DateSelectDialog;->setWidth(I)V

    .line 52
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/DateSelectDialog;->setHeight(I)V

    .line 53
    sget v0, Lcom/leaone/btcontrol/view_library/R$style;->popwindow_anim_style:I

    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/DateSelectDialog;->setAnimationStyle(I)V

    .line 55
    new-instance v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;-><init>(Lcom/chipsea/view/dialog/DateSelectDialog;)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    .line 56
    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->date_select_button_no:I

    .line 57
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->no:Landroid/widget/ImageView;

    .line 58
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->date_select_button_ok:I

    .line 59
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    .line 60
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->date_cancle:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->cancle:Landroid/view/View;

    .line 61
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->no:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->cancle:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->date_select_wheel_view_year:I

    .line 67
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/wheel/WheelView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->yearView:Lcom/chipsea/view/wheel/WheelView;

    .line 68
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mContext:Landroid/content/Context;

    const/16 v2, 0x76c

    const/16 v3, 0x834

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->yearAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/4 v1, 0x5

    .line 69
    invoke-virtual {v0, v1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 70
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->yearView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->yearAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v3, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->year:Ljava/lang/String;

    .line 71
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v3, v2

    .line 70
    invoke-direct {p0, v0, v1, v3}, Lcom/chipsea/view/dialog/DateSelectDialog;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 72
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->yearView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    .line 75
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->date_select_wheel_view_month:I

    .line 76
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/wheel/WheelView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->monthView:Lcom/chipsea/view/wheel/WheelView;

    .line 77
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mContext:Landroid/content/Context;

    const/4 v2, 0x1

    const/16 v3, 0xc

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->monthAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    .line 78
    invoke-virtual {v0, v2}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 79
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->monthView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->monthAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v3, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v3, v2

    invoke-direct {p0, v0, v1, v3}, Lcom/chipsea/view/dialog/DateSelectDialog;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 80
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->monthView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    .line 83
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->rootView:Landroid/view/View;

    sget v3, Lcom/leaone/btcontrol/view_library/R$id;->date_select_wheel_view_day:I

    .line 84
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/wheel/WheelView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->dayView:Lcom/chipsea/view/wheel/WheelView;

    .line 85
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mContext:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->year:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    .line 88
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/16 v5, 0xa

    if-ge v4, v5, :cond_111

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    .line 89
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_113

    :cond_111
    iget-object v4, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    :goto_113
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-01"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 86
    invoke-static {v3}, Lcom/chipsea/code/util/TimeUtil;->getDaysWithDate(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->dayAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/4 v1, 0x3

    .line 90
    invoke-virtual {v0, v1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 91
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->dayView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->dayAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v3, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->day:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v3, v2

    invoke-direct {p0, v0, v1, v3}, Lcom/chipsea/view/dialog/DateSelectDialog;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 92
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->dayView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V
    .registers 5

    const/4 v0, 0x0

    .line 105
    invoke-virtual {p1, v0}, Lcom/chipsea/view/wheel/WheelView;->setBackgroundColor(I)V

    .line 106
    invoke-virtual {p1, p2}, Lcom/chipsea/view/wheel/WheelView;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 107
    invoke-virtual {p1, p3}, Lcom/chipsea/view/wheel/WheelView;->setSelection(I)V

    .line 108
    iget-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mContext:Landroid/content/Context;

    .line 110
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    const/high16 v0, -0x1000000

    .line 108
    invoke-virtual {p2, p3, v0, p1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    return-void
.end method


# virtual methods
.method public getDate()Ljava/lang/String;
    .registers 5

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->year:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    .line 135
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0xa

    if-ge v2, v3, :cond_39

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    .line 136
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3b

    :cond_39
    iget-object v2, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    :goto_3b
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->day:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 124
    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_13

    .line 125
    iget-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->l:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_13

    .line 126
    iget-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->l:Landroid/view/View$OnClickListener;

    iget-object v0, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 129
    :cond_13
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/DateSelectDialog;->dismiss()V

    return-void
.end method

.method public onItemSelected(Lcom/chipsea/view/wheel/TosAdapterView;Landroid/view/View;IJ)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/view/wheel/TosAdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 144
    iget-object p4, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->yearView:Lcom/chipsea/view/wheel/WheelView;

    const-string p5, "-01"

    const-string v0, "0"

    const/16 v1, 0xa

    const-string v2, "-"

    const/high16 v3, -0x1000000

    if-ne p1, p4, :cond_77

    .line 145
    iget-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->yearAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object p4, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mContext:Landroid/content/Context;

    .line 146
    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v4, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p4, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    .line 145
    invoke-virtual {p1, p3, v3, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 147
    iget-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->yearAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/4 p3, 0x5

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 148
    check-cast p2, Landroid/widget/TextView;

    .line 149
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->year:Ljava/lang/String;

    .line 150
    iget-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->dayAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->year:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    .line 151
    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    if-ge p3, v1, :cond_60

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object p4, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_62

    :cond_60
    iget-object p3, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    :goto_62
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 150
    invoke-static {p2}, Lcom/chipsea/code/util/TimeUtil;->getDaysWithDate(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setDateRanger(I)V

    goto/16 :goto_10c

    .line 153
    :cond_77
    iget-object p4, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->monthView:Lcom/chipsea/view/wheel/WheelView;

    if-ne p1, p4, :cond_e3

    .line 154
    iget-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->monthAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object p4, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mContext:Landroid/content/Context;

    .line 155
    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v4, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p4, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    .line 154
    invoke-virtual {p1, p3, v3, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 156
    iget-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->monthAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 157
    check-cast p2, Landroid/widget/TextView;

    .line 158
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    .line 159
    iget-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->dayAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->year:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    .line 160
    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    if-ge p3, v1, :cond_cd

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object p4, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_cf

    :cond_cd
    iget-object p3, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->month:Ljava/lang/String;

    :goto_cf
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 159
    invoke-static {p2}, Lcom/chipsea/code/util/TimeUtil;->getDaysWithDate(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setDateRanger(I)V

    goto :goto_10c

    .line 162
    :cond_e3
    iget-object p4, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mHolder:Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/dialog/DateSelectDialog$ViewHolder;->dayView:Lcom/chipsea/view/wheel/WheelView;

    if-ne p1, p4, :cond_10c

    .line 163
    iget-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->dayAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object p4, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->mContext:Landroid/content/Context;

    .line 164
    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget p5, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p4, p5}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    .line 163
    invoke-virtual {p1, p3, v3, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 165
    iget-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->dayAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/4 p3, 0x3

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 166
    check-cast p2, Landroid/widget/TextView;

    .line 167
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/dialog/DateSelectDialog;->day:Ljava/lang/String;

    :cond_10c
    :goto_10c
    return-void
.end method

.method public onNothingSelected(Lcom/chipsea/view/wheel/TosAdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/view/wheel/TosAdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
