.class public Lcom/chipsea/view/edit/CustomEditText;
.super Landroid/widget/EditText;
.source "CustomEditText.java"


# static fields
.field public static final EX:I = 0x0

.field public static final HVCN:I = 0x1

.field public static final LT:I = 0x3

.field public static final LTEX:I = 0x2


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 33
    invoke-direct {p0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 34
    iput-object p1, p0, Lcom/chipsea/view/edit/CustomEditText;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 38
    invoke-direct {p0, p1, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 39
    iput-object p1, p0, Lcom/chipsea/view/edit/CustomEditText;->mContext:Landroid/content/Context;

    .line 40
    sget-object v0, Lcom/leaone/btcontrol/view_library/R$styleable;->CustomTextView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 41
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->CustomTextView_customtTextSize:I

    const/16 v0, 0x23

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 42
    invoke-virtual {p0, p2}, Lcom/chipsea/view/edit/CustomEditText;->setTextSize(I)V

    .line 43
    sget p2, Lcom/leaone/btcontrol/view_library/R$styleable;->CustomTextView_customtTypeface:I

    const/4 v0, 0x2

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 44
    invoke-virtual {p0, p2}, Lcom/chipsea/view/edit/CustomEditText;->setTypeface(I)V

    .line 45
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 49
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 50
    iput-object p1, p0, Lcom/chipsea/view/edit/CustomEditText;->mContext:Landroid/content/Context;

    return-void
.end method

.method private getFontSize(Landroid/content/Context;I)I
    .registers 5

    .line 143
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    const-string v1, "window"

    .line 145
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 146
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 147
    iget p1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p2, p2

    int-to-float p1, p1

    mul-float p2, p2, p1

    const/high16 p1, 0x44a00000    # 1280.0f

    div-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method

.method private isChinese()Z
    .registers 3

    .line 130
    iget-object v0, p0, Lcom/chipsea/view/edit/CustomEditText;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 131
    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    .line 132
    sget-object v1, Ljava/util/Locale;->CHINESE:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public getExTypeface()Landroid/graphics/Typeface;
    .registers 3

    .line 81
    invoke-direct {p0}, Lcom/chipsea/view/edit/CustomEditText;->isChinese()Z

    move-result v0

    if-nez v0, :cond_13

    .line 82
    iget-object v0, p0, Lcom/chipsea/view/edit/CustomEditText;->mContext:Landroid/content/Context;

    .line 83
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "fonts/ex.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    .line 85
    :cond_13
    sget-object v0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public getHvCnTypeface()Landroid/graphics/Typeface;
    .registers 3

    .line 93
    invoke-direct {p0}, Lcom/chipsea/view/edit/CustomEditText;->isChinese()Z

    move-result v0

    if-nez v0, :cond_13

    .line 94
    iget-object v0, p0, Lcom/chipsea/view/edit/CustomEditText;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "fonts/hvcn.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    .line 97
    :cond_13
    sget-object v0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public getLtExTypeface()Landroid/graphics/Typeface;
    .registers 3

    .line 105
    invoke-direct {p0}, Lcom/chipsea/view/edit/CustomEditText;->isChinese()Z

    move-result v0

    if-nez v0, :cond_13

    .line 106
    iget-object v0, p0, Lcom/chipsea/view/edit/CustomEditText;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "fonts/ltex.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    .line 109
    :cond_13
    sget-object v0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public getLtTypeface()Landroid/graphics/Typeface;
    .registers 3

    .line 117
    invoke-direct {p0}, Lcom/chipsea/view/edit/CustomEditText;->isChinese()Z

    move-result v0

    if-nez v0, :cond_13

    .line 118
    iget-object v0, p0, Lcom/chipsea/view/edit/CustomEditText;->mContext:Landroid/content/Context;

    .line 119
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "fonts/lt.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    .line 121
    :cond_13
    sget-object v0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public setTextSize(I)V
    .registers 3

    .line 54
    iget-object v0, p0, Lcom/chipsea/view/edit/CustomEditText;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0, p1}, Lcom/chipsea/view/edit/CustomEditText;->getFontSize(Landroid/content/Context;I)I

    move-result p1

    int-to-float p1, p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/view/edit/CustomEditText;->setTextSize(IF)V

    return-void
.end method

.method public setTypeface(I)V
    .registers 3

    if-eqz p1, :cond_24

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1c

    const/4 v0, 0x2

    if-eq p1, v0, :cond_14

    const/4 v0, 0x3

    if-eq p1, v0, :cond_c

    goto :goto_2b

    .line 66
    :cond_c
    invoke-virtual {p0}, Lcom/chipsea/view/edit/CustomEditText;->getLtTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/edit/CustomEditText;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_2b

    .line 69
    :cond_14
    invoke-virtual {p0}, Lcom/chipsea/view/edit/CustomEditText;->getLtExTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/edit/CustomEditText;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_2b

    .line 63
    :cond_1c
    invoke-virtual {p0}, Lcom/chipsea/view/edit/CustomEditText;->getHvCnTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/edit/CustomEditText;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_2b

    .line 60
    :cond_24
    invoke-virtual {p0}, Lcom/chipsea/view/edit/CustomEditText;->getExTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chipsea/view/edit/CustomEditText;->setTypeface(Landroid/graphics/Typeface;)V

    :goto_2b
    return-void
.end method
