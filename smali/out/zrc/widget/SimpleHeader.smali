.class public Lzrc/widget/SimpleHeader;
.super Ljava/lang/Object;
.source "SimpleHeader.java"

# interfaces
.implements Lzrc/widget/Headable;


# instance fields
.field private PI:F

.field private isClipCanvas:Z

.field private mCircleRadius:F

.field private mFontOffset:F

.field private mHeight:I

.field private mMsg:Ljava/lang/String;

.field private mPaint:Landroid/graphics/Paint;

.field private mPice:I

.field private mPointColor:I

.field private mPointRadius:F

.field private mState:I

.field private mTextColor:I

.field private mTime:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x40490fdb    # (float)Math.PI

    .line 13
    iput v0, p0, Lzrc/widget/SimpleHeader;->PI:F

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lzrc/widget/SimpleHeader;->mState:I

    const/4 v1, 0x6

    .line 15
    iput v1, p0, Lzrc/widget/SimpleHeader;->mPice:I

    .line 17
    iput v0, p0, Lzrc/widget/SimpleHeader;->mHeight:I

    .line 18
    iput v0, p0, Lzrc/widget/SimpleHeader;->mTime:I

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lzrc/widget/SimpleHeader;->mPointRadius:F

    .line 22
    iput v0, p0, Lzrc/widget/SimpleHeader;->mCircleRadius:F

    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lzrc/widget/SimpleHeader;->isClipCanvas:Z

    .line 28
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    .line 29
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 30
    iget-object v1, p0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 33
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/4 v2, 0x2

    const/high16 v3, 0x41a00000    # 20.0f

    .line 32
    invoke-static {v2, v3, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    .line 34
    iget-object v2, p0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 35
    iget-object v1, p0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v1, -0x1

    .line 36
    iput v1, p0, Lzrc/widget/SimpleHeader;->mTextColor:I

    .line 37
    iput v1, p0, Lzrc/widget/SimpleHeader;->mPointColor:I

    .line 38
    iget-object v1, p0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->top:F

    iget-object v2, p0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->bottom:F

    add-float/2addr v1, v2

    neg-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iput v1, p0, Lzrc/widget/SimpleHeader;->mFontOffset:F

    .line 40
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/high16 v2, 0x42340000    # 45.0f

    .line 40
    invoke-static {v0, v2, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lzrc/widget/SimpleHeader;->mHeight:I

    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 44
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/high16 v1, 0x40200000    # 2.5f

    .line 43
    invoke-static {v0, v1, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    iput p1, p0, Lzrc/widget/SimpleHeader;->mPointRadius:F

    const/high16 v0, 0x40600000    # 3.5f

    mul-float p1, p1, v0

    .line 45
    iput p1, p0, Lzrc/widget/SimpleHeader;->mCircleRadius:F

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;IIII)Z
    .registers 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    sub-int v3, p4, p2

    .line 79
    iget v4, v0, Lzrc/widget/SimpleHeader;->mHeight:I

    sub-int v5, p5, v2

    .line 81
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 82
    iget-boolean v6, v0, Lzrc/widget/SimpleHeader;->isClipCanvas:Z

    const/4 v7, 0x5

    const/4 v8, 0x1

    if-eqz v6, :cond_1e

    add-int/lit8 v6, p2, 0x5

    add-int/lit8 v9, p4, 0x5

    add-int/lit8 v10, p5, -0x1

    .line 83
    invoke-virtual {v1, v6, v8, v9, v10}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 85
    :cond_1e
    iget v6, v0, Lzrc/widget/SimpleHeader;->mState:I

    const/high16 v9, 0x43340000    # 180.0f

    const/16 v10, 0x168

    const/4 v12, 0x2

    if-eq v6, v8, :cond_181

    const/16 v13, 0xa

    if-eq v6, v12, :cond_a1

    const/4 v14, 0x3

    if-eq v6, v14, :cond_a1

    const/4 v8, 0x4

    if-eq v6, v8, :cond_34

    if-eq v6, v7, :cond_34

    goto :goto_9e

    :cond_34
    if-ge v5, v13, :cond_37

    goto :goto_9e

    .line 93
    :cond_37
    iget-object v6, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    iget v7, v0, Lzrc/widget/SimpleHeader;->mPointColor:I

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v6, 0x0

    .line 94
    :goto_3f
    iget v7, v0, Lzrc/widget/SimpleHeader;->mPice:I

    if-ge v6, v7, :cond_9e

    mul-int/lit8 v13, v4, 0x3

    .line 96
    div-int/2addr v13, v8

    if-ge v5, v13, :cond_4d

    mul-int/lit8 v13, v5, 0x10

    .line 97
    div-int/2addr v13, v4

    sub-int/2addr v13, v14

    goto :goto_52

    :cond_4d
    mul-int/lit16 v13, v5, 0x12c

    .line 99
    div-int/2addr v13, v4

    add-int/lit16 v13, v13, -0xd9

    .line 101
    :goto_52
    div-int v7, v10, v7

    mul-int v7, v7, v6

    sub-int/2addr v7, v13

    neg-int v7, v7

    int-to-float v7, v7

    iget v13, v0, Lzrc/widget/SimpleHeader;->PI:F

    mul-float v7, v7, v13

    div-float/2addr v7, v9

    const/high16 v13, 0x3f800000    # 1.0f

    if-gt v5, v4, :cond_6a

    int-to-float v15, v5

    int-to-float v8, v4

    div-float/2addr v15, v8

    sub-float v8, v13, v15

    mul-float v8, v8, v8

    sub-float/2addr v13, v8

    .line 111
    :cond_6a
    div-int/lit8 v8, v3, 0x2

    int-to-float v15, v8

    iget v11, v0, Lzrc/widget/SimpleHeader;->mCircleRadius:F

    sub-float v11, v15, v11

    mul-float v13, v13, v11

    sub-float/2addr v15, v13

    int-to-double v12, v8

    float-to-double v14, v15

    float-to-double v7, v7

    .line 112
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    mul-double v16, v16, v14

    add-double v12, v12, v16

    double-to-float v12, v12

    .line 113
    div-int/lit8 v13, v5, 0x2

    int-to-double v9, v13

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    mul-double v14, v14, v7

    add-double/2addr v9, v14

    double-to-float v7, v9

    int-to-float v8, v2

    add-float/2addr v7, v8

    .line 114
    iget v8, v0, Lzrc/widget/SimpleHeader;->mPointRadius:F

    iget-object v9, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v7, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    const/4 v8, 0x4

    const/high16 v9, 0x43340000    # 180.0f

    const/16 v10, 0x168

    const/4 v12, 0x2

    const/4 v14, 0x3

    goto :goto_3f

    :cond_9e
    :goto_9e
    const/4 v8, 0x0

    goto/16 :goto_1dd

    .line 138
    :cond_a1
    iget v6, v0, Lzrc/widget/SimpleHeader;->mTime:I

    const-string v7, "\u52a0\u8f7d\u6210\u529f"

    const-string v9, "\u52a0\u8f7d\u5931\u8d25"

    const/16 v10, 0x1e

    if-ge v6, v10, :cond_143

    .line 140
    iget-object v11, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    iget v12, v0, Lzrc/widget/SimpleHeader;->mPointColor:I

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v11, 0x0

    .line 141
    :goto_b3
    iget v12, v0, Lzrc/widget/SimpleHeader;->mPice:I

    if-ge v11, v12, :cond_10d

    .line 142
    iget v14, v0, Lzrc/widget/SimpleHeader;->mTime:I

    mul-int/lit8 v14, v14, 0xa

    const/16 v15, 0x168

    .line 143
    div-int v12, v15, v12

    mul-int v12, v12, v11

    sub-int/2addr v12, v14

    neg-int v12, v12

    int-to-float v12, v12

    iget v14, v0, Lzrc/widget/SimpleHeader;->PI:F

    mul-float v12, v12, v14

    const/high16 v14, 0x43340000    # 180.0f

    div-float/2addr v12, v14

    .line 144
    iget v14, v0, Lzrc/widget/SimpleHeader;->mCircleRadius:F

    int-to-float v15, v6

    mul-float v15, v15, v14

    add-float/2addr v14, v15

    .line 145
    div-int/lit8 v15, v3, 0x2

    move-object/from16 p2, v9

    int-to-double v8, v15

    float-to-double v14, v14

    move/from16 p4, v11

    float-to-double v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v19

    mul-double v19, v19, v14

    add-double v8, v8, v19

    double-to-float v8, v8

    if-ge v5, v4, :cond_ef

    .line 148
    div-int/lit8 v9, v4, 0x2

    sub-int v9, v5, v9

    int-to-double v12, v9

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    goto :goto_f6

    .line 150
    :cond_ef
    div-int/lit8 v9, v5, 0x2

    int-to-double v12, v9

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    :goto_f6
    mul-double v14, v14, v9

    add-double/2addr v12, v14

    double-to-float v9, v12

    int-to-float v10, v2

    add-float/2addr v9, v10

    .line 152
    iget v10, v0, Lzrc/widget/SimpleHeader;->mPointRadius:F

    iget-object v11, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9, v10, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v11, p4, 0x1

    move-object/from16 v9, p2

    const/4 v8, 0x1

    const/16 v10, 0x1e

    const/16 v13, 0xa

    goto :goto_b3

    :cond_10d
    move-object/from16 p2, v9

    .line 154
    iget-object v8, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    iget v9, v0, Lzrc/widget/SimpleHeader;->mTextColor:I

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 155
    iget-object v8, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    mul-int/lit16 v6, v6, 0xff

    const/16 v9, 0x1e

    div-int/2addr v6, v9

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 156
    iget-object v6, v0, Lzrc/widget/SimpleHeader;->mMsg:Ljava/lang/String;

    if-eqz v6, :cond_127

    move-object v7, v6

    const/4 v8, 0x2

    goto :goto_12f

    :cond_127
    iget v6, v0, Lzrc/widget/SimpleHeader;->mState:I

    const/4 v8, 0x2

    if-ne v6, v8, :cond_12d

    goto :goto_12f

    :cond_12d
    move-object/from16 v7, p2

    :goto_12f
    if-ge v5, v4, :cond_134

    .line 159
    div-int/2addr v4, v8

    sub-int/2addr v5, v4

    goto :goto_135

    .line 161
    :cond_134
    div-int/2addr v5, v8

    :goto_135
    int-to-float v4, v5

    .line 163
    div-int/2addr v3, v8

    int-to-float v3, v3

    int-to-float v2, v2

    add-float/2addr v4, v2

    iget v2, v0, Lzrc/widget/SimpleHeader;->mFontOffset:F

    add-float/2addr v4, v2

    iget-object v2, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v3, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_17a

    :cond_143
    move-object/from16 p2, v9

    .line 165
    iget-object v6, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    iget v8, v0, Lzrc/widget/SimpleHeader;->mTextColor:I

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 166
    iget-object v6, v0, Lzrc/widget/SimpleHeader;->mMsg:Ljava/lang/String;

    if-eqz v6, :cond_152

    move-object v7, v6

    goto :goto_15a

    :cond_152
    iget v6, v0, Lzrc/widget/SimpleHeader;->mState:I

    const/4 v8, 0x2

    if-ne v6, v8, :cond_158

    goto :goto_15a

    :cond_158
    move-object/from16 v7, p2

    :goto_15a
    if-ge v5, v4, :cond_16b

    .line 169
    div-int/lit8 v6, v4, 0x2

    sub-int v6, v5, v6

    int-to-float v6, v6

    .line 170
    iget-object v8, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    mul-int/lit16 v5, v5, 0xff

    div-int/2addr v5, v4

    invoke-virtual {v8, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v4, 0x2

    goto :goto_16e

    :cond_16b
    const/4 v4, 0x2

    .line 172
    div-int/2addr v5, v4

    int-to-float v6, v5

    .line 174
    :goto_16e
    div-int/2addr v3, v4

    int-to-float v3, v3

    int-to-float v2, v2

    add-float/2addr v6, v2

    iget v2, v0, Lzrc/widget/SimpleHeader;->mFontOffset:F

    add-float/2addr v6, v2

    iget-object v2, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v3, v6, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 176
    :goto_17a
    iget v2, v0, Lzrc/widget/SimpleHeader;->mTime:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v0, Lzrc/widget/SimpleHeader;->mTime:I

    goto :goto_1dc

    .line 119
    :cond_181
    iget-object v6, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    iget v8, v0, Lzrc/widget/SimpleHeader;->mPointColor:I

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v11, 0x0

    .line 120
    :goto_189
    iget v6, v0, Lzrc/widget/SimpleHeader;->mPice:I

    if-ge v11, v6, :cond_1d6

    .line 121
    iget v8, v0, Lzrc/widget/SimpleHeader;->mTime:I

    mul-int/lit8 v8, v8, 0x5

    const/16 v9, 0x168

    .line 122
    div-int v10, v9, v6

    mul-int v10, v10, v11

    sub-int/2addr v10, v8

    neg-int v6, v10

    int-to-float v6, v6

    iget v8, v0, Lzrc/widget/SimpleHeader;->PI:F

    mul-float v6, v6, v8

    const/high16 v8, 0x43340000    # 180.0f

    div-float/2addr v6, v8

    .line 123
    iget v10, v0, Lzrc/widget/SimpleHeader;->mCircleRadius:F

    const/4 v12, 0x2

    .line 124
    div-int/lit8 v13, v3, 0x2

    int-to-double v13, v13

    float-to-double v7, v10

    float-to-double v9, v6

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v18

    mul-double v18, v18, v7

    add-double v13, v13, v18

    double-to-float v6, v13

    if-ge v5, v4, :cond_1be

    .line 127
    div-int/lit8 v13, v4, 0x2

    sub-int v13, v5, v13

    int-to-double v13, v13

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    goto :goto_1c5

    .line 129
    :cond_1be
    div-int/lit8 v13, v5, 0x2

    int-to-double v13, v13

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    :goto_1c5
    mul-double v7, v7, v9

    add-double/2addr v13, v7

    double-to-float v7, v13

    int-to-float v8, v2

    add-float/2addr v7, v8

    .line 131
    iget v8, v0, Lzrc/widget/SimpleHeader;->mPointRadius:F

    iget-object v9, v0, Lzrc/widget/SimpleHeader;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v7, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x5

    goto :goto_189

    .line 133
    :cond_1d6
    iget v2, v0, Lzrc/widget/SimpleHeader;->mTime:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v0, Lzrc/widget/SimpleHeader;->mTime:I

    :goto_1dc
    const/4 v8, 0x1

    .line 179
    :goto_1dd
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return v8
.end method

.method public getHeight()I
    .registers 2

    .line 193
    iget v0, p0, Lzrc/widget/SimpleHeader;->mHeight:I

    return v0
.end method

.method public getState()I
    .registers 2

    .line 72
    iget v0, p0, Lzrc/widget/SimpleHeader;->mState:I

    return v0
.end method

.method public setCircleColor(I)V
    .registers 2

    .line 53
    iput p1, p0, Lzrc/widget/SimpleHeader;->mPointColor:I

    return-void
.end method

.method public setIsClipCanvas(Z)V
    .registers 2

    .line 57
    iput-boolean p1, p0, Lzrc/widget/SimpleHeader;->isClipCanvas:Z

    return-void
.end method

.method public setTextColor(I)V
    .registers 2

    .line 49
    iput p1, p0, Lzrc/widget/SimpleHeader;->mTextColor:I

    return-void
.end method

.method public stateChange(ILjava/lang/String;)V
    .registers 4

    .line 62
    iget v0, p0, Lzrc/widget/SimpleHeader;->mState:I

    if-eq v0, p1, :cond_7

    const/4 v0, 0x0

    .line 63
    iput v0, p0, Lzrc/widget/SimpleHeader;->mTime:I

    .line 65
    :cond_7
    iput p1, p0, Lzrc/widget/SimpleHeader;->mState:I

    .line 66
    iput-object p2, p0, Lzrc/widget/SimpleHeader;->mMsg:Ljava/lang/String;

    .line 67
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "zzSTATE"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public toastResultInOtherWay(Landroid/content/Context;I)V
    .registers 4

    const/4 v0, 0x2

    if-ne p2, v0, :cond_4

    goto :goto_16

    :cond_4
    const/4 v0, 0x3

    if-ne p2, v0, :cond_16

    .line 187
    iget-object p2, p0, Lzrc/widget/SimpleHeader;->mMsg:Ljava/lang/String;

    if-eqz p2, :cond_c

    goto :goto_e

    :cond_c
    const-string p2, "\u52a0\u8f7d\u5931\u8d25"

    :goto_e
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_16
    :goto_16
    return-void
.end method
