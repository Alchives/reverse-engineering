.class public Lcom/chipsea/view/dialog/STWeightSelectDialog;
.super Lcom/chipsea/view/dialog/BasePopudialog;
.source "STWeightSelectDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;
    }
.end annotation


# static fields
.field public static MODE_DYNAMIC_ADD_WEIGHT:I = 0x1

.field public static MODE_EDIT_TARGET_WEIGHT:I


# instance fields
.field private lbAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private lbValue:I

.field private mContext:Landroid/content/Context;

.field private mCurInfo:Lcom/chipsea/mode/RoleInfo;

.field private mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

.field private mShowMode:I

.field private stAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private stValue:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;ILcom/chipsea/mode/RoleInfo;)V
    .registers 5

    .line 59
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BasePopudialog;-><init>(Landroid/content/Context;)V

    .line 60
    iput-object p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    .line 61
    iput p3, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mShowMode:I

    .line 62
    iput-object p4, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    .line 63
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-nez p3, :cond_13

    .line 64
    invoke-direct {p0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->initValue()Ljava/lang/String;

    move-result-object p2

    :cond_13
    const-string p3, ":"

    .line 66
    invoke-virtual {p2, p3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 67
    array-length p3, p2

    const/4 p4, 0x2

    if-ne p3, p4, :cond_33

    const/4 p3, 0x0

    .line 68
    aget-object p3, p2, p3

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    iput p3, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->stValue:I

    const/4 p3, 0x1

    .line 69
    aget-object p2, p2, p3

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbValue:I

    .line 70
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->initRootView(Landroid/content/Context;)V

    :cond_33
    return-void
.end method

.method private initRootView(Landroid/content/Context;)V
    .registers 8

    .line 98
    iget v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mShowMode:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_11

    .line 99
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$layout;->item_inch_select_view:I

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    goto :goto_1b

    .line 101
    :cond_11
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$layout;->item_stweight_select_view:I

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 104
    :goto_1b
    invoke-virtual {p0, p1}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->setContentView(Landroid/view/View;)V

    const/4 v0, -0x1

    .line 105
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->setWidth(I)V

    .line 106
    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->setHeight(I)V

    .line 107
    sget v0, Lcom/leaone/btcontrol/view_library/R$style;->popwindow_anim_style:I

    invoke-virtual {p0, v0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->setAnimationStyle(I)V

    .line 109
    new-instance v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;-><init>(Lcom/chipsea/view/dialog/STWeightSelectDialog;)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    .line 110
    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->height_select_button_no:I

    .line 111
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->no:Landroid/widget/ImageView;

    .line 112
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->height_select_button_ok:I

    .line 113
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    .line 114
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->height_cancleView:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->cancle:Landroid/view/View;

    .line 115
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->no:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->cancle:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->height_text_view_feet:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 120
    iget-object v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    sget v3, Lcom/leaone/btcontrol/view_library/R$string;->stalias:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    sget v0, Lcom/leaone/btcontrol/view_library/R$id;->height_text_view_inch:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 123
    iget-object v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    sget v3, Lcom/leaone/btcontrol/view_library/R$string;->pounds:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->height_select_wheel_view_feet:I

    .line 126
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/wheel/WheelView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->stView:Lcom/chipsea/view/wheel/WheelView;

    .line 127
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    const/16 v4, 0x1f

    invoke-direct {v0, v1, v3, v4}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->stAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v1, 0x15

    .line 128
    invoke-virtual {v0, v1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 129
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->stView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->stAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget v5, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->stValue:I

    invoke-direct {p0, v0, v1, v5}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 130
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->stView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    .line 133
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->height_select_wheel_view_inch:I

    .line 134
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/wheel/WheelView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->lbView:Lcom/chipsea/view/wheel/WheelView;

    .line 135
    iget v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->stValue:I

    if-ne v0, v4, :cond_d6

    .line 136
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    const/4 v4, 0x6

    invoke-direct {v0, v1, v3, v4}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    goto :goto_e1

    .line 138
    :cond_d6
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    const/16 v4, 0xd

    invoke-direct {v0, v1, v3, v4}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    .line 141
    :goto_e1
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 142
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->lbView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget v3, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbValue:I

    invoke-direct {p0, v0, v1, v3}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 143
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->lbView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    .line 145
    iget v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mShowMode:I

    if-ne v0, v2, :cond_ff

    goto :goto_11a

    .line 147
    :cond_ff
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->st_stander_weight_value:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/text/CustomTextView;

    iput-object v1, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->standarWeighttValue:Lcom/chipsea/view/text/CustomTextView;

    .line 148
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    sget v1, Lcom/leaone/btcontrol/view_library/R$id;->st_stander_weight_unit:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/text/CustomTextView;

    iput-object p1, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->standarUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 149
    invoke-direct {p0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->initStandardValue()V

    :goto_11a
    return-void
.end method

.method private initStandardValue()V
    .registers 7

    .line 155
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    if-nez v0, :cond_10

    .line 156
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    .line 158
    :cond_10
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightStandard(F)[F

    move-result-object v0

    .line 159
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    const/4 v3, 0x0

    aget v3, v0, v3

    const-string v4, ""

    const/4 v5, 0x1

    invoke-virtual {v2, v3, v4, v5}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    aget v0, v0, v5

    invoke-virtual {v2, v0, v4, v5}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 160
    iget-object v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->standarWeighttValue:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v1, v0}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->standarUnit:Lcom/chipsea/view/text/CustomTextView;

    iget-object v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initValue()Ljava/lang/String;
    .registers 3

    .line 77
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mCurInfo:Lcom/chipsea/mode/RoleInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/code/db/RoleDataDBUtil;->findLastRoleDataByRoleId(I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 79
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v0

    float-to-int v0, v0

    int-to-float v0, v0

    const/high16 v1, 0x43480000    # 200.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_3c

    const/high16 v0, 0x43470000    # 199.0f

    goto :goto_3c

    .line 84
    :cond_21
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u7537"

    .line 85
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    const/high16 v0, 0x42700000    # 60.0f

    goto :goto_3c

    :cond_3a
    const/high16 v0, 0x42480000    # 50.0f

    .line 92
    :cond_3c
    :goto_3c
    invoke-static {v0}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2ST(F)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V
    .registers 5

    const/4 v0, 0x0

    .line 167
    invoke-virtual {p1, v0}, Lcom/chipsea/view/wheel/WheelView;->setBackgroundColor(I)V

    .line 168
    invoke-virtual {p1, p2}, Lcom/chipsea/view/wheel/WheelView;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 170
    invoke-virtual {p1, p3}, Lcom/chipsea/view/wheel/WheelView;->setSelection(I)V

    .line 171
    iget-object p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    const/high16 v0, -0x1000000

    invoke-virtual {p2, p3, v0, p1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    return-void
.end method


# virtual methods
.method public getLbValue()I
    .registers 2

    .line 53
    iget v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbValue:I

    return v0
.end method

.method public getStValue()I
    .registers 2

    .line 49
    iget v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->stValue:I

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 176
    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_13

    .line 177
    iget-object p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->l:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_13

    .line 178
    iget-object p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->l:Landroid/view/View$OnClickListener;

    iget-object v0, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->ok:Landroid/widget/ImageView;

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 181
    :cond_13
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/STWeightSelectDialog;->dismiss()V

    return-void
.end method

.method public onItemSelected(Lcom/chipsea/view/wheel/TosAdapterView;Landroid/view/View;IJ)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/view/wheel/TosAdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 186
    iget-object p4, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->stView:Lcom/chipsea/view/wheel/WheelView;

    const/16 p5, 0x1f

    const/high16 v0, -0x1000000

    const/4 v1, 0x6

    if-ne p1, p4, :cond_47

    .line 187
    iget-object p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->stAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object p4, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    .line 189
    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v2, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p4, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    .line 187
    invoke-virtual {p1, p3, v0, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 190
    iget-object p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->stAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 p3, 0x15

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 191
    check-cast p2, Landroid/widget/TextView;

    .line 192
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->stValue:I

    if-ne p1, p5, :cond_3d

    .line 194
    iget-object p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    invoke-virtual {p1, v1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setDateRanger(I)V

    .line 195
    iput v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbValue:I

    goto :goto_7d

    .line 197
    :cond_3d
    iget-object p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 p2, 0xd

    invoke-virtual {p1, p2}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setDateRanger(I)V

    .line 198
    iput p2, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbValue:I

    goto :goto_7d

    .line 200
    :cond_47
    iget-object p4, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mHolder:Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/view/dialog/STWeightSelectDialog$ViewHolder;->lbView:Lcom/chipsea/view/wheel/WheelView;

    if-ne p1, p4, :cond_7d

    .line 201
    iget-object p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object p4, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->mContext:Landroid/content/Context;

    .line 203
    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v2, Lcom/leaone/btcontrol/view_library/R$color;->darkGrey:I

    invoke-virtual {p4, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    .line 201
    invoke-virtual {p1, p3, v0, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 204
    iget-object p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 p3, 0x13

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 205
    check-cast p2, Landroid/widget/TextView;

    .line 206
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbValue:I

    .line 207
    iget p2, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->stValue:I

    if-ne p2, p5, :cond_7d

    if-le p1, v1, :cond_7d

    .line 208
    iput v1, p0, Lcom/chipsea/view/dialog/STWeightSelectDialog;->lbValue:I

    :cond_7d
    :goto_7d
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
