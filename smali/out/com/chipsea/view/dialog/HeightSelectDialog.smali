.class public Lcom/chipsea/view/dialog/HeightSelectDialog;
.super Lcom/chipsea/view/dialog/BasePopudialog;
.source "HeightSelectDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;
    }
.end annotation


# static fields
.field public static final MODE_INCH:I = 0x0

.field public static final MODE_MITR:I = 0x1


# instance fields
.field private feet:F

.field private feetAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private heightAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private inch:F

.field private inchAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private mContext:Landroid/content/Context;

.field private mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

.field private mode:I

.field private value:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 42
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 31
    iput p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mode:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II)V
    .registers 5

    .line 52
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 31
    iput v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mode:I

    .line 53
    iput-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mContext:Landroid/content/Context;

    .line 54
    iput p2, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->value:I

    .line 55
    iput p3, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mode:I

    .line 56
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->initRootView(Landroid/content/Context;)V

    return-void
.end method

.method private initCmDialog(Landroid/content/Context;)V
    .registers 5

    .line 105
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$layout;->item_height_select_view:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 107
    invoke-virtual {p0, p1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->setContentView(Landroid/view/View;)V

    const/4 v0, -0x1

    .line 108
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/HeightSelectDialog;->setWidth(I)V

    .line 109
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/HeightSelectDialog;->setHeight(I)V

    .line 110
    sget v0, Lcom/leaone/btcontrol/view_library/R$style;->popwindow_anim_style:I

    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/HeightSelectDialog;->setAnimationStyle(I)V

    .line 112
    new-instance v0, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;-><init>(Lcom/chipsea/view/dialog/HeightSelectDialog;)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    .line 113
    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->height_select_button_no:I

    .line 114
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->no:Landroid/widget/ImageView;

    .line 115
    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->height_select_button_ok:I

    .line 116
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    .line 117
    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->height_cancleView:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->cancle:Landroid/view/View;

    .line 118
    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->no:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->cancle:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->height_select_wheel_view_height:I

    .line 124
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/wheel/WheelView;

    iput-object p1, v0, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->heightView:Lcom/chipsea/view/wheel/WheelView;

    .line 125
    new-instance p1, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mContext:Landroid/content/Context;

    const/16 v1, 0x32

    const/16 v2, 0x12c

    invoke-direct {p1, v0, v1, v2}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->heightAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v0, 0x11

    .line 126
    invoke-virtual {p1, v0}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 127
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->heightView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->heightAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget v2, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->value:I

    sub-int/2addr v2, v1

    invoke-direct {p0, p1, v0, v2}, Lcom/chipsea/view/dialog/HeightSelectDialog;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 128
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->heightView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private initInchDialog(Landroid/content/Context;)V
    .registers 7

    .line 68
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/leaone/btcontrol/view_library/R$layout;->item_inch_select_view:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 70
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/HeightSelectDialog;->setContentView(Landroid/view/View;)V

    const/4 v1, -0x1

    .line 71
    invoke-virtual {p0, v1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->setWidth(I)V

    .line 72
    invoke-virtual {p0, v1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->setHeight(I)V

    .line 73
    sget v1, Lcom/leaone/btcontrol/view_library/R$style;->popwindow_anim_style:I

    invoke-virtual {p0, v1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->setAnimationStyle(I)V

    .line 75
    new-instance v1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    invoke-direct {v1, p0}, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;-><init>(Lcom/chipsea/view/dialog/HeightSelectDialog;)V

    iput-object v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    .line 76
    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->height_select_button_no:I

    .line 77
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->no:Landroid/widget/ImageView;

    .line 78
    iget-object v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->height_select_button_ok:I

    .line 79
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    .line 80
    iget-object v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->height_cancleView:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->cancle:Landroid/view/View;

    .line 81
    iget-object v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->no:Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    iget-object v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    iget-object v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->cancle:Landroid/view/View;

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    iget-object v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    sget v2, Lcom/leaone/btcontrol/view_library/R$id;->height_select_wheel_view_feet:I

    .line 87
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/chipsea/view/wheel/WheelView;

    iput-object v2, v1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->feetView:Lcom/chipsea/view/wheel/WheelView;

    .line 88
    new-instance v1, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v2, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    const/16 v4, 0xa

    invoke-direct {v1, v2, v3, v4}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->feetAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v2, 0x15

    .line 89
    invoke-virtual {v1, v2}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 90
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object p1

    iget v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->value:I

    int-to-float v1, v1

    const-string v2, "cm"

    const-string v4, "feet"

    invoke-virtual {p1, v1, v2, v4}, Lcom/chipsea/code/util/StandardUtil;->getExchangeLength(FLjava/lang/String;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->feet:F

    .line 91
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->feetView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->feetAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget v2, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->feet:F

    float-to-int v2, v2

    sub-int/2addr v2, v3

    invoke-direct {p0, p1, v1, v2}, Lcom/chipsea/view/dialog/HeightSelectDialog;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 92
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->feetView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    .line 95
    iget p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->feet:F

    float-to-int v1, p1

    int-to-float v1, v1

    sub-float/2addr p1, v1

    const/high16 v1, 0x41400000    # 12.0f

    mul-float p1, p1, v1

    iput p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->inch:F

    .line 96
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->height_select_wheel_view_inch:I

    .line 97
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chipsea/view/wheel/WheelView;

    iput-object v0, p1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->inchView:Lcom/chipsea/view/wheel/WheelView;

    .line 98
    new-instance p1, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mContext:Landroid/content/Context;

    const/16 v1, 0xb

    invoke-direct {p1, v0, v3, v1}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->inchAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v0, 0x13

    .line 99
    invoke-virtual {p1, v0}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 100
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->inchView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->inchAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->inch:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sub-int/2addr v1, v3

    invoke-direct {p0, p1, v0, v1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 101
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->inchView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private initRootView(Landroid/content/Context;)V
    .registers 4

    .line 60
    iget v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_9

    .line 61
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->initCmDialog(Landroid/content/Context;)V

    goto :goto_c

    .line 63
    :cond_9
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/HeightSelectDialog;->initInchDialog(Landroid/content/Context;)V

    :goto_c
    return-void
.end method

.method private initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V
    .registers 5

    const/4 v0, 0x0

    .line 140
    invoke-virtual {p1, v0}, Lcom/chipsea/view/wheel/WheelView;->setBackgroundColor(I)V

    .line 141
    invoke-virtual {p1, p2}, Lcom/chipsea/view/wheel/WheelView;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 143
    invoke-virtual {p1, p3}, Lcom/chipsea/view/wheel/WheelView;->setSelection(I)V

    .line 144
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mContext:Landroid/content/Context;

    .line 146
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    const/high16 v0, -0x1000000

    .line 144
    invoke-virtual {p2, p3, v0, p1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    return-void
.end method


# virtual methods
.method public getMode()I
    .registers 2

    .line 173
    iget v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mode:I

    return v0
.end method

.method public getModeInch()I
    .registers 6

    .line 189
    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    .line 190
    iget v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->feet:F

    float-to-int v1, v1

    int-to-float v1, v1

    const-string v2, "feet"

    const-string v3, "cm"

    invoke-virtual {v0, v1, v2, v3}, Lcom/chipsea/code/util/StandardUtil;->getExchangeLength(FLjava/lang/String;Ljava/lang/String;)F

    move-result v1

    .line 192
    iget v2, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->inch:F

    const-string v4, "inch"

    invoke-virtual {v0, v2, v4, v3}, Lcom/chipsea/code/util/StandardUtil;->getExchangeLength(FLjava/lang/String;Ljava/lang/String;)F

    move-result v0

    add-float/2addr v1, v0

    float-to-int v0, v1

    .line 194
    iget v1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->value:I

    sub-int v2, v0, v1

    if-eqz v2, :cond_2a

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2a

    const/4 v3, -0x1

    if-ne v2, v3, :cond_29

    goto :goto_2a

    :cond_29
    return v0

    :cond_2a
    :goto_2a
    return v1
.end method

.method public getModeMitr()I
    .registers 2

    .line 181
    iget v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->value:I

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 160
    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_13

    .line 161
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->l:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_13

    .line 162
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->l:Landroid/view/View$OnClickListener;

    iget-object v0, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 165
    :cond_13
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/HeightSelectDialog;->dismiss()V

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

    .line 205
    iget p4, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mode:I

    const/high16 p5, -0x1000000

    const/4 v0, 0x1

    if-ne p4, v0, :cond_30

    .line 206
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->heightAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object p4, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mContext:Landroid/content/Context;

    .line 208
    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    .line 206
    invoke-virtual {p1, p3, p5, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 209
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->heightAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 p3, 0x11

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 210
    check-cast p2, Landroid/widget/TextView;

    .line 211
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->value:I

    goto :goto_8f

    .line 213
    :cond_30
    iget-object p4, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->feetView:Lcom/chipsea/view/wheel/WheelView;

    if-ne p1, p4, :cond_60

    .line 214
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->feetAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object p4, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mContext:Landroid/content/Context;

    .line 216
    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    .line 214
    invoke-virtual {p1, p3, p5, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 217
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->feetAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 p3, 0x15

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 218
    check-cast p2, Landroid/widget/TextView;

    .line 219
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->feet:F

    goto :goto_8f

    .line 220
    :cond_60
    iget-object p4, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/dialog/HeightSelectDialog$ViewHolder;->inchView:Lcom/chipsea/view/wheel/WheelView;

    if-ne p1, p4, :cond_8f

    .line 221
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->inchAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object p4, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->mContext:Landroid/content/Context;

    .line 223
    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    .line 221
    invoke-virtual {p1, p3, p5, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 224
    iget-object p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->inchAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 p3, 0x13

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 225
    check-cast p2, Landroid/widget/TextView;

    .line 226
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/chipsea/view/dialog/HeightSelectDialog;->inch:F

    :cond_8f
    :goto_8f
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
