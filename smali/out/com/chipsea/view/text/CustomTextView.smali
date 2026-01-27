.class public Lcom/chipsea/view/text/CustomTextView;
.super Landroid/widget/TextView;
.source "CustomTextView.java"


# static fields
.field public static final CONDL:I = 0x4

.field public static final CONDM:I = 0x5

.field public static final DIN:I = 0x8

.field public static final DINCOND_BLACK:I = 0x9

.field public static final EX:I = 0x0

.field public static final HVCN:I = 0x1

.field public static final LT:I = 0x3

.field public static final LTEX:I = 0x2

.field public static final PROL:I = 0x6

.field public static final PROR:I = 0x7


# instance fields
.field protected mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 39
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 40
    iput-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 44
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 45
    iput-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    .line 46
    sget-object v0, Lcom/leaone/btcontrol/view_library/R$styleable;->CustomTextView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 47
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->CustomTextView_customtTextSize:I

    const/16 v0, 0x23

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 48
    invoke-virtual {p0, p2}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(I)V

    .line 49
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->CustomTextView_customtTypeface:I

    const/16 v0, 0x8

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 50
    invoke-virtual {p0, p2}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(I)V

    .line 51
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 55
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 56
    iput-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static getCondLTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 123
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/cond_light.otf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method public static getCondMTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 127
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/cond_medium.otf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method public static getExTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 136
    invoke-static {p0}, Lcom/chipsea/view/text/CustomTextView;->isChinese(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 138
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/ex.otf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    .line 140
    :cond_11
    sget-object p0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    return-object p0
.end method

.method private getFontSize(Landroid/content/Context;I)I
    .registers 5

    .line 191
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    const-string v1, "window"

    .line 193
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 194
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 195
    iget p1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p2, p2

    int-to-float p1, p1

    mul-float p2, p2, p1

    const/high16 p1, 0x44a00000    # 1280.0f

    div-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method

.method public static getHvCnTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 149
    invoke-static {p0}, Lcom/chipsea/view/text/CustomTextView;->isChinese(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 150
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/hvcn.otf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    .line 153
    :cond_11
    sget-object p0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    return-object p0
.end method

.method public static getLtExTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 162
    invoke-static {p0}, Lcom/chipsea/view/text/CustomTextView;->isChinese(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 163
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/ltex.otf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    .line 166
    :cond_11
    sget-object p0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    return-object p0
.end method

.method public static getLtTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 175
    invoke-static {p0}, Lcom/chipsea/view/text/CustomTextView;->isChinese(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 177
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/lt.otf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    .line 179
    :cond_11
    sget-object p0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    return-object p0
.end method

.method public static getProLTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 102
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/pro_light.otf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method private static isChinese(Landroid/content/Context;)Z
    .registers 2

    .line 106
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {p0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->CHINESE:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getDinTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 3

    .line 114
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "fonts/DINCond-Medium.otf"

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method

.method public getDincondBlackTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 3

    .line 118
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "fonts/DINCond-Black.otf"

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method

.method public getProRTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 3

    .line 110
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "fonts/pro_regular.otf"

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method

.method public setTextSize(I)V
    .registers 3

    .line 60
    iget-object v0, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0, p1}, Lcom/chipsea/view/text/CustomTextView;->getFontSize(Landroid/content/Context;I)I

    move-result p1

    int-to-float p1, p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/view/text/CustomTextView;->setTextSize(IF)V

    return-void
.end method

.method public setTypeface(I)V
    .registers 2

    packed-switch p1, :pswitch_data_68

    goto :goto_67

    .line 93
    :pswitch_4
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->getDincondBlackTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_67

    .line 90
    :pswitch_e
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->getDinTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_67

    .line 87
    :pswitch_18
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->getProRTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_67

    .line 84
    :pswitch_22
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/view/text/CustomTextView;->getProLTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_67

    .line 81
    :pswitch_2c
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/view/text/CustomTextView;->getCondMTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_67

    .line 78
    :pswitch_36
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/view/text/CustomTextView;->getCondLTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_67

    .line 72
    :pswitch_40
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/view/text/CustomTextView;->getLtTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_67

    .line 75
    :pswitch_4a
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/view/text/CustomTextView;->getLtExTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_67

    .line 69
    :pswitch_54
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/view/text/CustomTextView;->getHvCnTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_67

    .line 66
    :pswitch_5e
    iget-object p1, p0, Lcom/chipsea/view/text/CustomTextView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/chipsea/view/text/CustomTextView;->getExTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/text/CustomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    :goto_67
    return-void

    :pswitch_data_68
    .packed-switch 0x0
        :pswitch_5e
        :pswitch_54
        :pswitch_4a
        :pswitch_40
        :pswitch_36
        :pswitch_2c
        :pswitch_22
        :pswitch_18
        :pswitch_e
        :pswitch_4
    .end packed-switch
.end method
