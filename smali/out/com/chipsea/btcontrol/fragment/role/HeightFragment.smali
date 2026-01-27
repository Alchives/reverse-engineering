.class public Lcom/chipsea/btcontrol/fragment/role/HeightFragment;
.super Landroidx/fragment/app/Fragment;
.source "HeightFragment.java"

# interfaces
.implements Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;
    }
.end annotation


# static fields
.field private static feet:F = 0.0f

.field private static inch:F = 0.0f

.field private static value:I = 0xaa


# instance fields
.field private feetAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private heightAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private inchAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

.field private instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

.field private mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

.field private mParentView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method public static getModeInch(Landroid/content/Context;)I
    .registers 5

    .line 119
    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object p0

    .line 120
    sget v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->feet:F

    float-to-int v0, v0

    int-to-float v0, v0

    const-string v1, "feet"

    const-string v2, "cm"

    invoke-virtual {p0, v0, v1, v2}, Lcom/chipsea/code/util/StandardUtil;->getExchangeLength(FLjava/lang/String;Ljava/lang/String;)F

    move-result v0

    .line 122
    sget v1, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->inch:F

    const-string v3, "inch"

    invoke-virtual {p0, v1, v3, v2}, Lcom/chipsea/code/util/StandardUtil;->getExchangeLength(FLjava/lang/String;Ljava/lang/String;)F

    move-result p0

    add-float/2addr v0, p0

    float-to-int p0, v0

    .line 124
    sget v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->value:I

    sub-int v0, p0, v0

    .line 125
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getModeInch"

    invoke-static {v2, v1}, Lcom/chipsea/code/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_40

    const/4 v1, 0x1

    if-eq v0, v1, :cond_40

    const/4 v1, -0x1

    if-ne v0, v1, :cond_3f

    goto :goto_40

    :cond_3f
    return p0

    .line 127
    :cond_40
    :goto_40
    sget p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->value:I

    return p0
.end method

.method public static getModeMitr()I
    .registers 1

    .line 111
    sget v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->value:I

    return v0
.end method

.method private initCmView()V
    .registers 5

    .line 74
    new-instance v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/role/HeightFragment;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    .line 76
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->height_select_wheel_view_height:I

    .line 77
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/wheel/WheelView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->heightView:Lcom/chipsea/view/wheel/WheelView;

    .line 78
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    const/16 v2, 0x32

    const/16 v3, 0x12c

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->heightAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v1, 0x11

    .line 79
    invoke-virtual {v0, v1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 80
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->heightView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->heightAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    sget v3, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->value:I

    sub-int/2addr v3, v2

    invoke-direct {p0, v0, v1, v3}, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 81
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->heightView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private initInchView()V
    .registers 6

    .line 52
    new-instance v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    invoke-direct {v0, p0}, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;-><init>(Lcom/chipsea/btcontrol/fragment/role/HeightFragment;)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    .line 54
    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mParentView:Landroid/view/View;

    sget v2, Lcom/leaone/btcontrol/main/R$id;->height_select_wheel_view_feet:I

    .line 55
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/wheel/WheelView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->feetView:Lcom/chipsea/view/wheel/WheelView;

    .line 56
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    const/4 v2, 0x0

    const/16 v3, 0xa

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->feetAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v1, 0x15

    .line 57
    invoke-virtual {v0, v1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 58
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    invoke-static {v0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v0

    sget v1, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->value:I

    int-to-float v1, v1

    const-string v3, "cm"

    const-string v4, "feet"

    invoke-virtual {v0, v1, v3, v4}, Lcom/chipsea/code/util/StandardUtil;->getExchangeLength(FLjava/lang/String;Ljava/lang/String;)F

    move-result v0

    sput v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->feet:F

    .line 59
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->feetView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->feetAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    sget v3, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->feet:F

    float-to-int v3, v3

    sub-int/2addr v3, v2

    invoke-direct {p0, v0, v1, v3}, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 60
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->feetView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    .line 63
    sget v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->feet:F

    float-to-int v1, v0

    int-to-float v1, v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x41400000    # 12.0f

    mul-float v0, v0, v1

    sput v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->inch:F

    .line 64
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mParentView:Landroid/view/View;

    sget v3, Lcom/leaone/btcontrol/main/R$id;->height_select_wheel_view_inch:I

    .line 65
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/chipsea/view/wheel/WheelView;

    iput-object v1, v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->inchView:Lcom/chipsea/view/wheel/WheelView;

    .line 66
    new-instance v0, Lcom/chipsea/view/adapter/WheelViewAdapter;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    const/16 v3, 0xb

    invoke-direct {v0, v1, v2, v3}, Lcom/chipsea/view/adapter/WheelViewAdapter;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->inchAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 v1, 0x13

    .line 67
    invoke-virtual {v0, v1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 68
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->inchView:Lcom/chipsea/view/wheel/WheelView;

    iget-object v1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->inchAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    sget v3, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->inch:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-int/2addr v3, v2

    invoke-direct {p0, v0, v1, v3}, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V

    .line 69
    iget-object v0, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->inchView:Lcom/chipsea/view/wheel/WheelView;

    invoke-virtual {v0, p0}, Lcom/chipsea/view/wheel/WheelView;->setOnItemSelectedListener(Lcom/chipsea/view/wheel/TosAdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private initWheelView(Lcom/chipsea/view/wheel/WheelView;Lcom/chipsea/view/adapter/WheelViewAdapter;I)V
    .registers 5

    const/4 v0, 0x0

    .line 93
    invoke-virtual {p1, v0}, Lcom/chipsea/view/wheel/WheelView;->setBackgroundColor(I)V

    .line 94
    invoke-virtual {p1, p2}, Lcom/chipsea/view/wheel/WheelView;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 96
    invoke-virtual {p1, p3}, Lcom/chipsea/view/wheel/WheelView;->setSelection(I)V

    const-string p1, "#A0ffffff"

    .line 97
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    const/4 v0, -0x1

    invoke-virtual {p2, p3, v0, p1}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6

    .line 39
    invoke-virtual {p0}, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    check-cast p3, Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    iput-object p3, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    .line 40
    invoke-static {p3}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p3

    invoke-virtual {p3}, Lcom/chipsea/code/util/PrefsUtil;->getIntLengthUnit()I

    move-result p3

    const/4 v0, 0x0

    const/16 v1, 0x579

    if-ne p3, v1, :cond_21

    .line 42
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->item_role_inch_select_view:I

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mParentView:Landroid/view/View;

    .line 43
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->initInchView()V

    goto :goto_2c

    .line 45
    :cond_21
    sget p3, Lcom/leaone/btcontrol/main/R$layout;->item_role_height_select_view:I

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mParentView:Landroid/view/View;

    .line 46
    invoke-direct {p0}, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->initCmView()V

    .line 48
    :goto_2c
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mParentView:Landroid/view/View;

    return-object p1
.end method

.method public onItemSelected(Lcom/chipsea/view/wheel/TosAdapterView;Landroid/view/View;IJ)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chipsea/view/wheel/TosAdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 136
    iget-object p4, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->instance:Lcom/chipsea/btcontrol/activity/family/RoleAddActivity;

    invoke-static {p4}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p4

    invoke-virtual {p4}, Lcom/chipsea/code/util/PrefsUtil;->getIntLengthUnit()I

    move-result p4

    const-string p5, "#A0ffffff"

    const/4 v0, -0x1

    const/16 v1, 0x578

    if-ne p4, v1, :cond_32

    .line 137
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->heightAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    invoke-static {p5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    invoke-virtual {p1, p3, v0, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 138
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->heightAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 p3, 0x11

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 139
    check-cast p2, Landroid/widget/TextView;

    .line 140
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    sput p1, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->value:I

    goto :goto_81

    .line 142
    :cond_32
    iget-object p4, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->feetView:Lcom/chipsea/view/wheel/WheelView;

    if-ne p1, p4, :cond_5a

    .line 143
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->feetAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    invoke-static {p5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    invoke-virtual {p1, p3, v0, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 144
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->feetAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 p3, 0x15

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 145
    check-cast p2, Landroid/widget/TextView;

    .line 146
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    sput p1, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->feet:F

    goto :goto_81

    .line 147
    :cond_5a
    iget-object p4, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->mHolder:Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;

    iget-object p4, p4, Lcom/chipsea/btcontrol/fragment/role/HeightFragment$ViewHolder;->inchView:Lcom/chipsea/view/wheel/WheelView;

    if-ne p1, p4, :cond_81

    .line 148
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->inchAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    invoke-static {p5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    invoke-virtual {p1, p3, v0, p4}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setTextColor(III)V

    .line 149
    iget-object p1, p0, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->inchAdapter:Lcom/chipsea/view/adapter/WheelViewAdapter;

    const/16 p3, 0x13

    invoke-virtual {p1, p3}, Lcom/chipsea/view/adapter/WheelViewAdapter;->setGravity(I)V

    .line 150
    check-cast p2, Landroid/widget/TextView;

    .line 151
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    sput p1, Lcom/chipsea/btcontrol/fragment/role/HeightFragment;->inch:F

    :cond_81
    :goto_81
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
