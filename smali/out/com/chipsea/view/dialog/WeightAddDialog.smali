.class public Lcom/chipsea/view/dialog/WeightAddDialog;
.super Lcom/chipsea/view/dialog/BaseDialog;
.source "WeightAddDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;
    }
.end annotation


# instance fields
.field private mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

.field private scaleProperty:B

.field private scaleValue:Ljava/lang/String;

.field private value:F


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .registers 7

    .line 40
    invoke-direct {p0, p1}, Lcom/chipsea/view/dialog/BaseDialog;-><init>(Landroid/content/Context;)V

    .line 41
    new-instance v0, Landroid/app/Dialog;

    sget v1, Lcom/leaone/btcontrol/view_library/R$style;->dialog_style:I

    invoke-direct {v0, p1, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->dialog:Landroid/app/Dialog;

    .line 42
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/leaone/btcontrol/view_library/R$layout;->item_weight_add:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 43
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->dialog:Landroid/app/Dialog;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v2}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    new-instance p2, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    invoke-direct {p2, p0, v1}, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;-><init>(Lcom/chipsea/view/dialog/WeightAddDialog;Lcom/chipsea/view/dialog/WeightAddDialog$1;)V

    iput-object p2, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    .line 46
    sget p3, Lcom/leaone/btcontrol/view_library/R$id;->add_weight_ruler_unit:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    iput-object p3, p2, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->addUnit:Lcom/chipsea/view/text/CustomTextView;

    .line 47
    iget-object p2, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/view_library/R$id;->add_weight_ruler_value:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/chipsea/view/text/CustomTextView;

    iput-object p3, p2, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    .line 48
    iget-object p2, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/view_library/R$id;->add_weight_cancel:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p2, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->cancel:Landroid/widget/ImageView;

    .line 49
    iget-object p2, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/view_library/R$id;->add_sure:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p2, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->sure:Landroid/widget/ImageView;

    .line 50
    iget-object p2, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    sget p3, Lcom/leaone/btcontrol/view_library/R$id;->add_weight_ruler:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/chipsea/view/ruler/RulerWheel;

    iput-object p1, p2, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->rulerWheel:Lcom/chipsea/view/ruler/RulerWheel;

    .line 52
    iget-object p1, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->cancel:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 53
    iget-object p1, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->sure:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    iget-object p1, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    iget-object p1, p1, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->rulerWheel:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-virtual {p1, p0}, Lcom/chipsea/view/ruler/RulerWheel;->setScrollingListener(Lcom/chipsea/view/ruler/RulerWheel$OnWheelScrollListener;)V

    .line 55
    invoke-direct {p0}, Lcom/chipsea/view/dialog/WeightAddDialog;->initValue()V

    return-void
.end method

.method private initValue()V
    .registers 11

    .line 59
    new-instance v0, Ljava/text/DecimalFormatSymbols;

    invoke-direct {v0}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 v1, 0x2e

    .line 60
    invoke-virtual {v0, v1}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 61
    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "##0.0"

    invoke-direct {v1, v2, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    .line 62
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v0

    .line 65
    iget-object v2, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/chipsea/code/db/RoleDataDBUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/db/RoleDataDBUtil;

    move-result-object v2

    iget-object v3, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->context:Landroid/content/Context;

    invoke-static {v3}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chipsea/code/db/RoleDataDBUtil;->findLastRoleDataByRoleId(I)Lcom/chipsea/mode/RoleDataInfo;

    move-result-object v2

    const/high16 v3, 0x41200000    # 10.0f

    if-eqz v2, :cond_40

    .line 67
    invoke-virtual {v2}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v2

    mul-float v2, v2, v3

    float-to-int v2, v2

    int-to-float v2, v2

    goto :goto_5b

    .line 69
    :cond_40
    iget-object v2, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v2

    const-string v4, "\u7537"

    .line 70
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_59

    const/high16 v2, 0x44160000    # 600.0f

    goto :goto_5b

    :cond_59
    const/high16 v2, 0x43fa0000    # 500.0f

    :goto_5b
    const/16 v4, 0x57a

    if-ne v0, v4, :cond_66

    const/16 v0, 0xfa0

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v2, v2, v4

    goto :goto_7d

    :cond_66
    const/16 v4, 0x579

    if-ne v0, v4, :cond_7b

    const/16 v0, 0x1194

    .line 81
    iget-object v4, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->context:Landroid/content/Context;

    invoke-static {v4}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v4

    const-string v5, "KG"

    const-string v6, "LB"

    invoke-virtual {v4, v2, v5, v6}, Lcom/chipsea/code/util/StandardUtil;->getExchangeWeight(FLjava/lang/String;Ljava/lang/String;)F

    move-result v2

    goto :goto_7d

    :cond_7b
    const/16 v0, 0x7d0

    .line 83
    :goto_7d
    iget-object v4, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->addUnit:Lcom/chipsea/view/text/CustomTextView;

    iget-object v5, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->context:Landroid/content/Context;

    sget v6, Lcom/leaone/btcontrol/view_library/R$string;->roleDataAdd:I

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->context:Landroid/content/Context;

    iget-object v9, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->context:Landroid/content/Context;

    invoke-static {v9}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v9

    invoke-virtual {v9}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    iget-object v4, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    iget-object v4, v4, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->rulerWheel:Lcom/chipsea/view/ruler/RulerWheel;

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v4, v5, v0}, Lcom/chipsea/view/ruler/RulerWheel;->setValue(II)V

    .line 85
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    div-float/2addr v2, v3

    float-to-double v2, v2

    invoke-virtual {v1, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .registers 2

    .line 89
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_9

    .line 90
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_9
    return-void
.end method

.method public getScaleProperty()B
    .registers 2

    .line 107
    iget-byte v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->scaleProperty:B

    return v0
.end method

.method public getScaleValue()Ljava/lang/String;
    .registers 2

    .line 115
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->scaleValue:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()F
    .registers 2

    .line 99
    iget v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->value:F

    return v0
.end method

.method public onChanged(Lcom/chipsea/view/ruler/RulerWheel;II)V
    .registers 4

    int-to-float p1, p3

    const/high16 p2, 0x41200000    # 10.0f

    div-float/2addr p1, p2

    .line 144
    iget-object p2, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    iget-object p2, p2, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/chipsea/view/text/CustomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 119
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    iget-object v0, v0, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->sure:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_77

    .line 120
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v0

    .line 121
    iget-object v1, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    .line 122
    invoke-virtual {v1}, Lcom/chipsea/view/text/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-nez v1, :cond_1d

    const-string v1, "0"

    goto :goto_29

    :cond_1d
    iget-object v1, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->mViewHolder:Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;

    iget-object v1, v1, Lcom/chipsea/view/dialog/WeightAddDialog$ViewHolder;->value:Lcom/chipsea/view/text/CustomTextView;

    invoke-virtual {v1}, Lcom/chipsea/view/text/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_29
    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    .line 121
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iput v1, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->value:F

    const/4 v1, 0x1

    .line 123
    iput-byte v1, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->scaleProperty:B

    .line 124
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->value:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->scaleValue:Ljava/lang/String;

    const/16 v1, 0x57a

    if-ne v0, v1, :cond_5e

    .line 126
    iget v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->value:F

    invoke-static {v0}, Lcom/chipsea/btlib/util/WeightUnitUtil;->JIN2KG(F)F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->value:F

    const/16 v0, 0x9

    .line 127
    iput-byte v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->scaleProperty:B

    goto :goto_6e

    :cond_5e
    const/16 v1, 0x579

    if-ne v0, v1, :cond_6e

    .line 131
    iget v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->value:F

    invoke-static {v0}, Lcom/chipsea/btlib/util/WeightUnitUtil;->LB2KG(F)F

    move-result v0

    iput v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->value:F

    const/16 v0, 0x11

    .line 132
    iput-byte v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->scaleProperty:B

    .line 134
    :cond_6e
    :goto_6e
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->l:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_77

    .line 135
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->l:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 138
    :cond_77
    invoke-virtual {p0}, Lcom/chipsea/view/dialog/WeightAddDialog;->dismiss()V

    return-void
.end method

.method public onScrollingFinished(Lcom/chipsea/view/ruler/RulerWheel;)V
    .registers 2

    return-void
.end method

.method public onScrollingStarted(Lcom/chipsea/view/ruler/RulerWheel;)V
    .registers 2

    return-void
.end method

.method public showDialog()V
    .registers 2

    .line 159
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_9

    .line 160
    iget-object v0, p0, Lcom/chipsea/view/dialog/WeightAddDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_9
    return-void
.end method
