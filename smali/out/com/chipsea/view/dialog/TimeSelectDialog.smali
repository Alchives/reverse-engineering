.class public Lcom/chipsea/view/dialog/TimeSelectDialog;
.super Lcom/chipsea/view/dialog/BasePopudialog;
.source "TimeSelectDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;
    }
.end annotation


# instance fields
.field private hour:Ljava/lang/String;

.field private hourAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private mContext:Landroid/content/Context;

.field private mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

.field private mTimeStateSelectDialog:Lcom/chipsea/view/dialog/TimeStateSelectDialog;

.field private minute:Ljava/lang/String;

.field private minuteAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private parent:Landroid/view/ViewGroup;

.field private rootView:Landroid/view/View;

.field private state:Ljava/lang/String;

.field private time:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 39
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;-><init>(Landroid/content/Context;)V

    const-string v0, "00"

    .line 31
    iput-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->hour:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->minute:Ljava/lang/String;

    .line 40
    iput-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mContext:Landroid/content/Context;

    .line 41
    iput-object p3, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->time:Ljava/lang/String;

    .line 42
    iput-object p4, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->state:Ljava/lang/String;

    .line 43
    iput-object p2, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->parent:Landroid/view/ViewGroup;

    .line 44
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/TimeSelectDialog;->initRootView(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/chipsea/view/dialog/TimeSelectDialog;)Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    return-object p0
.end method

.method private closeTimeSateSelectDialog()V
    .registers 2

    .line 156
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mTimeStateSelectDialog:Lcom/chipsea/view/dialog/TimeStateSelectDialog;

    if-eqz v0, :cond_a

    .line 157
    invoke-virtual {v0}, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->dismiss()V

    const/4 v0, 0x0

    .line 158
    iput-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mTimeStateSelectDialog:Lcom/chipsea/view/dialog/TimeStateSelectDialog;

    :cond_a
    return-void
.end method

.method private initRootView(Landroid/content/Context;)V
    .registers 6

    .line 48
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->time:Ljava/lang/String;

    if-nez v0, :cond_c

    const-string v0, "HH:mm"

    .line 49
    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getCurrentTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->time:Ljava/lang/String;

    .line 51
    :cond_c
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->time:Ljava/lang/String;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 52
    aget-object v2, v0, v1

    iput-object v2, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->hour:Ljava/lang/String;

    const/4 v2, 0x1

    .line 53
    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->minute:Ljava/lang/String;

    .line 54
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v2, Lcom/leaone/btcontrol/view_library/R$layout;->item_time_select_view:I

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->rootView:Landroid/view/View;

    .line 55
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/TimeSelectDialog;->setContentView(Landroid/view/View;)V

    const/4 v0, -0x1

    .line 56
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/TimeSelectDialog;->setWidth(I)V

    .line 57
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/TimeSelectDialog;->setHeight(I)V

    .line 58
    sget v0, Lcom/leaone/btcontrol/view_library/R$style;->popwindow_anim_style:I

    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/TimeSelectDialog;->setAnimationStyle(I)V

    .line 60
    new-instance v0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;-><init>(Lcom/chipsea/view/dialog/TimeSelectDialog;)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    .line 61
    iget-object v2, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->rootView:Landroid/view/View;

    sget v3, Lcom/leaone/btcontrol/view_library/R$id;->height_select_button_no:I

    .line 62
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->no:Landroid/widget/ImageView;

    .line 63
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v2, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->rootView:Landroid/view/View;

    sget v3, Lcom/leaone/btcontrol/view_library/R$id;->height_select_button_ok:I

    .line 64
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    .line 65
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v2, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->rootView:Landroid/view/View;

    sget v3, Lcom/leaone/btcontrol/view_library/R$id;->item_time_state_select_button:I

    .line 66
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout;

    iput-object v2, v0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->stateButton:Landroid/widget/RelativeLayout;

    .line 67
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v2, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->rootView:Landroid/view/View;

    sget v3, Lcom/leaone/btcontrol/view_library/R$id;->item_time_state:I

    .line 68
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->timeState:Landroid/widget/TextView;

    .line 69
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->no:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->stateButton:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->state:Ljava/lang/String;

    sget v2, Lcom/leaone/btcontrol/view_library/R$string;->justOne:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a4

    .line 74
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->timeState:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/view_library/R$string;->justOne:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_d3

    .line 75
    :cond_a4
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->state:Ljava/lang/String;

    sget v2, Lcom/leaone/btcontrol/view_library/R$string;->everyDay:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_bc

    .line 76
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->timeState:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/view_library/R$string;->everyDay:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_d3

    .line 77
    :cond_bc
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->state:Ljava/lang/String;

    sget v2, Lcom/leaone/btcontrol/view_library/R$string;->monToFri:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_d3

    .line 78
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->timeState:Landroid/widget/TextView;

    sget v0, Lcom/leaone/btcontrol/view_library/R$string;->monToFri:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 82
    :cond_d3
    :goto_d3
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->time_select_wheel_view_hour:I

    .line 83
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/wheel/WheelView;

    iput-object v0, p1, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->hourView:Lcom/chipsea/view/wheel/WheelView;

    .line 84
    new-instance p1, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mContext:Landroid/content/Context;

    const/16 v2, 0x17

    invoke-direct {p1, v0, v1, v2}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->hourAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v0, 0x15

    .line 85
    invoke-virtual {p1, v0}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 86
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->hourView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->hourAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v2, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->hour:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sub-int/2addr v2, v1

    invoke-direct {p0, p1, v0, v2}, Lcom/chipsea/view/dialog/TimeSelectDialog;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 87
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->hourView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    .line 90
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->rootView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->time_select_wheel_view_minute:I

    .line 91
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/wheel/WheelView;

    iput-object v0, p1, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->minuteView:Lcom/chipsea/view/wheel/WheelView;

    .line 92
    new-instance p1, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mContext:Landroid/content/Context;

    const/16 v2, 0x3b

    invoke-direct {p1, v0, v1, v2}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->minuteAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v0, 0x13

    .line 93
    invoke-virtual {p1, v0}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 94
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->minuteView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->minuteAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v2, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->minute:Ljava/lang/String;

    .line 95
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sub-int/2addr v2, v1

    .line 94
    invoke-direct {p0, p1, v0, v2}, Lcom/chipsea/view/dialog/TimeSelectDialog;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 96
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->minuteView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V
    .registers 5

    const/4 v0, 0x0

    .line 108
    invoke-virtual {p1, v0}, Lcom/chipsea/view/wheel/WheelView;->setBackgroundColor(I)V

    .line 109
    invoke-virtual {p1, p2}, Lcom/chipsea/view/wheel/WheelView;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 111
    invoke-virtual {p1, p3}, Lcom/chipsea/view/wheel/WheelView;->setSelection(I)V

    .line 112
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mContext:Landroid/content/Context;

    .line 113
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    const/high16 v0, -0x1000000

    .line 112
    invoke-virtual {p2, p3, v0, p1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    return-void
.end method

.method private showTimeSateSelectDialog()V
    .registers 5

    .line 166
    invoke-direct {p0}, Lcom/chipsea/view/dialog/TimeSelectDialog;->closeTimeSateSelectDialog()V

    .line 167
    new-instance v0, Lcom/chipsea/view/dialog/TimeStateSelectDialog;

    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/chipsea/view/dialog/TimeStateSelectDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mTimeStateSelectDialog:Lcom/chipsea/view/dialog/TimeStateSelectDialog;

    .line 168
    new-instance v1, Lcom/chipsea/view/dialog/TimeSelectDialog$1;

    invoke-direct {v1, p0}, Lcom/chipsea/view/dialog/TimeSelectDialog$1;-><init>(Lcom/chipsea/view/dialog/TimeSelectDialog;)V

    invoke-virtual {v0, v1}, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->seOnChangedListener(Lcom/chipsea/code/listener/OnChangedListener;)V

    .line 174
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mTimeStateSelectDialog:Lcom/chipsea/view/dialog/TimeStateSelectDialog;

    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->parent:Landroid/view/ViewGroup;

    const/16 v2, 0x50

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/chipsea/view/dialog/TimeStateSelectDialog;->showAtLocation(Landroid/view/View;III)V

    return-void
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .registers 6

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->hour:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "0"

    const/16 v3, 0xa

    if-ge v1, v3, :cond_29

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->hour:Ljava/lang/String;

    .line 131
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2b

    :cond_29
    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->hour:Ljava/lang/String;

    :goto_2b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->minute:Ljava/lang/String;

    .line 133
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-ge v1, v3, :cond_55

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->minute:Ljava/lang/String;

    .line 134
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_57

    :cond_55
    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->minute:Ljava/lang/String;

    :goto_57
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->timeState:Landroid/widget/TextView;

    .line 135
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 140
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_13

    .line 141
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->l:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_f

    .line 142
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->l:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 144
    :cond_f
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/TimeSelectDialog;->dismiss()V

    goto :goto_26

    .line 145
    :cond_13
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->no:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_1d

    .line 146
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/TimeSelectDialog;->dismiss()V

    goto :goto_26

    .line 147
    :cond_1d
    iget-object v0, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->stateButton:Landroid/widget/RelativeLayout;

    if-ne p1, v0, :cond_26

    .line 148
    invoke-direct {p0}, Lcom/chipsea/view/dialog/TimeSelectDialog;->showTimeSateSelectDialog()V

    :cond_26
    :goto_26
    return-void
.end method

.method public onItemSelected(Lcom/chipsea/view/wheel/TosAdapterView;Landroid/view/View;IJ)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/view/wheel/TosAdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 180
    iget-object p4, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->hourView:Lcom/chipsea/view/wheel/WheelView;

    const/high16 p5, -0x1000000

    if-ne p1, p4, :cond_2d

    .line 181
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->hourAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object p4, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mContext:Landroid/content/Context;

    .line 182
    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    .line 181
    invoke-virtual {p1, p3, p5, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 183
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->hourAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 p3, 0x15

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 184
    check-cast p2, Landroid/widget/TextView;

    .line 185
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->hour:Ljava/lang/String;

    goto :goto_57

    .line 186
    :cond_2d
    iget-object p4, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mHolder:Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/dialog/TimeSelectDialog$ViewHolder;->minuteView:Lcom/chipsea/view/wheel/WheelView;

    if-ne p1, p4, :cond_57

    .line 187
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->minuteAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object p4, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->mContext:Landroid/content/Context;

    .line 188
    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    .line 187
    invoke-virtual {p1, p3, p5, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 189
    iget-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->minuteAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 p3, 0x13

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 190
    check-cast p2, Landroid/widget/TextView;

    .line 191
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/view/dialog/TimeSelectDialog;->minute:Ljava/lang/String;

    :cond_57
    :goto_57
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
