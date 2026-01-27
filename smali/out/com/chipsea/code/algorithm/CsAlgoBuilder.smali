.class public Lcom/chipsea/code/algorithm/CsAlgoBuilder;
.super Ljava/lang/Object;
.source "CsAlgoBuilder.java"


# instance fields
.field private Age:I

.field private H:F

.field private Sex:B

.field private Wt:F

.field private Z:F


# direct methods
.method public constructor <init>(FBIFFLjava/util/Date;FLjava/util/Date;)V
    .registers 9

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput p1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    .line 39
    iput p4, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    .line 40
    iput-byte p2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    .line 41
    iput p3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    .line 43
    invoke-virtual {p6}, Ljava/util/Date;->getTime()J

    move-result-wide p1

    invoke-virtual {p8}, Ljava/util/Date;->getTime()J

    move-result-wide p3

    sub-long/2addr p1, p3

    const-wide/16 p3, 0x3e8

    div-long/2addr p1, p3

    const-wide/16 p3, 0x3c

    .line 44
    div-long/2addr p1, p3

    .line 45
    invoke-direct {p0, p1, p2, p5, p7}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calResistance(JFF)F

    move-result p1

    iput p1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    return-void
.end method

.method public constructor <init>(FFBIF)V
    .registers 6

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    .line 27
    iput p2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    .line 28
    iput-byte p3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    .line 29
    iput p4, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    .line 30
    iput p5, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    return-void
.end method

.method public static calBodyAge(FFBIF)I
    .registers 7

    const p2, -0x418b923a    # -0.2387f

    mul-float p0, p0, p2

    const p2, 0x3e67381d    # 0.2258f

    mul-float p1, p1, p2

    add-float/2addr p0, p1

    float-to-double p0, p0

    int-to-double p2, p3

    const-wide v0, 0x3fd617c1bda5119dL    # 0.3452

    mul-double p2, p2, v0

    add-double/2addr p0, p2

    float-to-double p2, p4

    const-wide v0, 0x3ff447ae147ae148L    # 1.2675

    mul-double p2, p2, v0

    add-double/2addr p0, p2

    const-wide p2, 0x40230425aee631f9L    # 9.5081

    add-double/2addr p0, p2

    .line 141
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p1, p0

    const/16 p0, 0x50

    const/16 p2, 0x12

    if-ge p1, p2, :cond_32

    const/16 p1, 0x12

    goto :goto_36

    :cond_32
    if-le p1, p0, :cond_36

    const/16 p1, 0x50

    :cond_36
    :goto_36
    return p1
.end method

.method public static calFM(FF)F
    .registers 2

    mul-float p1, p1, p0

    const/high16 p0, 0x42c80000    # 100.0f

    div-float/2addr p1, p0

    return p1
.end method

.method public static calLBM(FF)F
    .registers 2

    .line 664
    invoke-static {p0, p1}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calFM(FF)F

    move-result p1

    sub-float/2addr p0, p1

    return p0
.end method

.method public static calOD(Lcom/chipsea/mode/RoleDataInfo;FFBI)F
    .registers 6

    .line 649
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getBw()F

    move-result p4

    const/4 v0, 0x0

    cmpl-float p4, p4, v0

    if-lez p4, :cond_e

    .line 650
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getBw()F

    move-result p0

    goto :goto_12

    .line 652
    :cond_e
    invoke-static {p3, p1}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBW(BF)F

    move-result p0

    :goto_12
    sub-float/2addr p2, p0

    div-float/2addr p2, p0

    const/high16 p0, 0x42c80000    # 100.0f

    mul-float p2, p2, p0

    return p2
.end method

.method public static calPM(FBFF)F
    .registers 5

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    const/high16 p1, 0x40400000    # 3.0f

    goto :goto_8

    :cond_6
    const/high16 p1, 0x40200000    # 2.5f

    :goto_8
    const/high16 v0, 0x42c80000    # 100.0f

    sub-float p2, v0, p2

    sub-float/2addr p2, p3

    div-float/2addr p1, p0

    mul-float p1, p1, v0

    sub-float/2addr p2, p1

    return p2
.end method

.method private calResistance(JFF)F
    .registers 9

    const/4 v0, 0x0

    cmpl-float v1, p3, v0

    if-eqz v1, :cond_83

    cmpl-float v1, p4, v0

    if-nez v1, :cond_b

    goto/16 :goto_83

    :cond_b
    cmpl-float v1, p3, p4

    if-nez v1, :cond_10

    return p3

    :cond_10
    const-wide/16 v1, 0x1e

    cmp-long v3, p1, v1

    if-lez v3, :cond_17

    return p3

    :cond_17
    sub-float p1, p3, p4

    const/high16 p2, 0x41800000    # 16.0f

    const/high16 v1, 0x41c00000    # 24.0f

    cmpg-float v2, p1, v1

    if-gtz v2, :cond_29

    cmpl-float v2, p1, v0

    if-lez v2, :cond_29

    :goto_25
    div-float/2addr p1, p2

    :goto_26
    add-float p3, p4, p1

    goto :goto_83

    :cond_29
    const/high16 v2, -0x3e400000    # -24.0f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_34

    cmpl-float v0, p1, v2

    if-ltz v0, :cond_34

    goto :goto_25

    :cond_34
    const/high16 p2, 0x42000000    # 32.0f

    const/high16 v0, 0x40800000    # 4.0f

    cmpl-float v1, p1, v1

    if-lez v1, :cond_42

    cmpg-float v1, p1, p2

    if-gtz v1, :cond_42

    :goto_40
    div-float/2addr p1, v0

    goto :goto_26

    :cond_42
    const/high16 v1, -0x3e000000    # -32.0f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_4d

    cmpl-float v2, p1, v1

    if-ltz v2, :cond_4d

    goto :goto_40

    :cond_4d
    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v3, 0x42800000    # 64.0f

    cmpl-float p2, p1, p2

    if-lez p2, :cond_5b

    cmpg-float p2, p1, v3

    if-gtz p2, :cond_5b

    :goto_59
    div-float/2addr p1, v2

    goto :goto_26

    :cond_5b
    const/high16 p2, -0x3d800000    # -64.0f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_66

    cmpl-float v1, p1, p2

    if-ltz v1, :cond_66

    goto :goto_59

    :cond_66
    const/high16 v1, 0x40400000    # 3.0f

    cmpl-float v2, p1, v3

    if-lez v2, :cond_78

    const/high16 v2, 0x42b20000    # 89.0f

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_78

    :goto_72
    mul-float p3, p3, v1

    add-float/2addr p4, p3

    div-float p3, p4, v0

    goto :goto_83

    :cond_78
    cmpg-float p2, p1, p2

    if-gez p2, :cond_83

    const/high16 p2, -0x3d4e0000    # -89.0f

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_83

    goto :goto_72

    :cond_83
    :goto_83
    return p3
.end method

.method public static calSLM(FF)F
    .registers 2

    mul-float p1, p1, p0

    const/high16 p0, 0x42c80000    # 100.0f

    div-float/2addr p1, p0

    return p1
.end method

.method public static calScore(FFBIFFF)F
    .registers 14

    const/4 v0, 0x0

    const/16 v1, 0x11

    if-le p3, v1, :cond_107

    mul-float p0, p0, p0

    div-float p0, p1, p0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float p0, p0, v1

    mul-float p0, p0, v1

    const v2, -0x3f4a0c4a    # -5.686f

    mul-float v3, p0, p0

    mul-float v3, v3, v2

    const v2, 0x4371b333    # 241.7f

    mul-float p0, p0, v2

    add-float/2addr v3, p0

    const p0, 0x451a6000    # 2470.0f

    sub-float/2addr v3, p0

    const/high16 p0, 0x425c0000    # 55.0f

    cmpg-float v2, v3, p0

    if-gez v2, :cond_28

    const/high16 v3, 0x425c0000    # 55.0f

    :cond_28
    const/high16 v2, 0x42c00000    # 96.0f

    cmpl-float v4, v3, v2

    if-lez v4, :cond_30

    const/high16 v3, 0x42c00000    # 96.0f

    :cond_30
    const v2, 0x3cf5c28f    # 0.03f

    int-to-float p3, p3

    mul-float p3, p3, v2

    add-float/2addr p4, p3

    const/4 p3, 0x1

    if-ne p2, p3, :cond_5f

    const p2, 0x38e38a7e    # 1.085E-4f

    mul-float p3, p4, p4

    mul-float v2, p3, p4

    mul-float v4, v2, p4

    mul-float v4, v4, p2

    const p2, 0x3b507853    # 0.003181f

    mul-float v2, v2, p2

    sub-float/2addr v4, v2

    const p2, 0x3e972474    # 0.2952f

    mul-float p3, p3, p2

    sub-float/2addr v4, p3

    const p2, 0x412d999a    # 10.85f

    mul-float p4, p4, p2

    add-float/2addr v4, p4

    const p2, 0x3ed97f63    # 0.4248f

    add-float/2addr v4, p2

    const p2, 0x3f451eb8    # 0.77f

    goto :goto_83

    :cond_5f
    const p2, 0x3981725b    # 2.469E-4f

    mul-float p3, p4, p4

    mul-float v2, p3, p4

    mul-float v4, v2, p4

    mul-float v4, v4, p2

    const p2, 0x3ce46499    # 0.02788f

    mul-float v2, v2, p2

    sub-float/2addr v4, v2

    const p2, 0x3f75aee6    # 0.9597f

    mul-float p3, p3, p2

    add-float/2addr v4, p3

    const p2, 0x412051ec    # 10.02f

    mul-float p4, p4, p2

    sub-float/2addr v4, p4

    const p2, 0x42a0d70a    # 80.42f

    add-float/2addr v4, p2

    const p2, 0x3f3c28f6    # 0.735f

    :goto_83
    mul-float p1, p1, p2

    float-to-double p2, v4

    const-wide v5, 0x404b800000000000L    # 55.0

    cmpg-double p4, p2, v5

    if-gez p4, :cond_90

    goto :goto_91

    :cond_90
    move p0, v4

    :goto_91
    const/high16 p2, 0x42b40000    # 90.0f

    add-float/2addr p5, p2

    sub-float/2addr p5, p1

    cmpl-float p1, p5, v1

    if-lez p1, :cond_9a

    goto :goto_9b

    :cond_9a
    move v1, p5

    :goto_9b
    float-to-double p1, p6

    const-wide/high16 p3, 0x402e000000000000L    # 15.0

    const/high16 p5, -0x3db80000    # -50.0f

    cmpl-double v2, p1, p3

    if-ltz v2, :cond_a7

    const/high16 v2, -0x3db80000    # -50.0f

    goto :goto_d0

    :cond_a7
    const p1, 0x3bec52a4    # 0.007212f

    mul-float p2, p6, p6

    mul-float p3, p2, p6

    mul-float p4, p3, p6

    mul-float v2, p4, p6

    mul-float v2, v2, p1

    const p1, 0x3e90a3d7    # 0.2825f

    mul-float p4, p4, p1

    sub-float/2addr v2, p4

    const p1, 0x407a5e35    # 3.912f

    mul-float p3, p3, p1

    add-float/2addr v2, p3

    const p1, 0x41b228f6    # 22.27f

    mul-float p2, p2, p1

    sub-float/2addr v2, p2

    const p1, 0x41f30a3d    # 30.38f

    mul-float p1, p1, p6

    add-float/2addr v2, p1

    const p1, 0x42b2b333    # 89.35f

    add-float/2addr v2, p1

    :goto_d0
    cmpg-float p1, v2, p5

    if-gez p1, :cond_d5

    goto :goto_d6

    :cond_d5
    move p5, v2

    :goto_d6
    const p1, 0x3da3d70a    # 0.08f

    const p2, 0x3ecccccd    # 0.4f

    cmpl-float p3, p6, v0

    if-nez p3, :cond_e4

    const p1, 0x3ef5c28f    # 0.48f

    goto :goto_ea

    :cond_e4
    const p1, 0x3ecccccd    # 0.4f

    const v0, 0x3da3d70a    # 0.08f

    :goto_ea
    const p3, 0x3dcccccd    # 0.1f

    mul-float p1, p1, v3

    mul-float p2, p2, p0

    add-float/2addr p1, p2

    mul-float p3, p3, v1

    add-float/2addr p1, p3

    mul-float v0, v0, p5

    add-float/2addr p1, v0

    float-to-int p0, p1

    const/16 p1, 0x2d

    if-ge p0, p1, :cond_ff

    const/16 p0, 0x2d

    :cond_ff
    const/16 p1, 0x64

    if-le p0, p1, :cond_105

    const/16 p0, 0x64

    :cond_105
    int-to-float p0, p0

    return p0

    :cond_107
    return v0
.end method

.method public static calShape(FFBIF)F
    .registers 5

    mul-float p0, p0, p0

    div-float/2addr p1, p0

    const/high16 p0, 0x42c80000    # 100.0f

    mul-float p1, p1, p0

    mul-float p1, p1, p0

    .line 697
    invoke-static {p4, p1, p2, p3}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getShape(FFBI)F

    move-result p0

    return p0
.end method

.method private getBFR_Raw()F
    .registers 7

    .line 153
    iget-byte v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    const/high16 v1, 0x42c80000    # 100.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    if-ne v0, v3, :cond_2f

    const v0, -0x415645a2    # -0.3315f

    .line 154
    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v3, v3, v0

    const v0, 0x3f1f212d    # 0.6216f

    iget v4, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v0, v0, v4

    add-float/2addr v3, v0

    const v0, 0x3c95e9e2    # 0.0183f

    iget v5, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    int-to-float v5, v5

    mul-float v5, v5, v2

    mul-float v5, v5, v0

    add-float/2addr v3, v5

    const v0, 0x3c0b4396    # 0.0085f

    iget v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    mul-float v2, v2, v0

    add-float/2addr v3, v2

    const v0, 0x41b46e98    # 22.554f

    goto :goto_54

    :cond_2f
    const v0, -0x415566cf    # -0.3332f

    .line 156
    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v3, v3, v0

    const v0, 0x3f403afb    # 0.7509f

    iget v4, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v0, v0, v4

    add-float/2addr v3, v0

    const v0, 0x3ca0902e    # 0.0196f

    iget v5, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    int-to-float v5, v5

    mul-float v5, v5, v2

    mul-float v5, v5, v0

    add-float/2addr v3, v5

    const v0, 0x3bebedfa    # 0.0072f

    iget v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    mul-float v2, v2, v0

    add-float/2addr v3, v2

    const v0, 0x41b5c120

    :goto_54
    add-float/2addr v3, v0

    div-float/2addr v3, v4

    mul-float v3, v3, v1

    return v3
.end method

.method public static getBMR(Ljava/lang/String;FII)F
    .registers 5

    const-string v0, "\u7537"

    .line 358
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    const p0, 0x415b3333    # 13.7f

    mul-float p1, p1, p0

    const/high16 p0, 0x40a00000    # 5.0f

    int-to-float p2, p2

    mul-float p2, p2, p0

    add-float/2addr p1, p2

    const p0, 0x40d9999a    # 6.8f

    int-to-float p2, p3

    mul-float p2, p2, p0

    sub-float/2addr p1, p2

    const/high16 p0, 0x42840000    # 66.0f

    goto :goto_33

    :cond_1d
    const p0, 0x4119999a    # 9.6f

    mul-float p1, p1, p0

    const p0, 0x3fe66666    # 1.8f

    int-to-float p2, p2

    mul-float p2, p2, p0

    add-float/2addr p1, p2

    const p0, 0x40966666    # 4.7f

    int-to-float p2, p3

    mul-float p2, p2, p0

    sub-float/2addr p1, p2

    const p0, 0x4423c000    # 655.0f

    :goto_33
    add-float/2addr p1, p0

    .line 364
    new-instance p0, Ljava/math/BigDecimal;

    float-to-double p1, p1

    invoke-direct {p0, p1, p2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p1, 0x1

    const/4 p2, 0x4

    .line 365
    invoke-virtual {p0, p1, p2}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigDecimal;->floatValue()F

    move-result p0

    return p0
.end method

.method private static getBW(BF)F
    .registers 3

    const/4 v0, 0x1

    if-ne p0, v0, :cond_a

    const/high16 p0, 0x42a00000    # 80.0f

    sub-float/2addr p1, p0

    const p0, 0x3f333333    # 0.7f

    goto :goto_10

    :cond_a
    const/high16 p0, 0x428c0000    # 70.0f

    sub-float/2addr p1, p0

    const p0, 0x3f19999a    # 0.6f

    :goto_10
    mul-float p1, p1, p0

    return p1
.end method

.method private getSLM_Raw()F
    .registers 6

    .line 251
    invoke-direct {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBFR_Raw()F

    move-result v0

    const/high16 v1, 0x428c0000    # 70.0f

    const v2, 0x3d4ccccd    # 0.05f

    const/high16 v3, 0x42340000    # 45.0f

    cmpl-float v3, v0, v3

    if-lez v3, :cond_19

    .line 253
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v2, v2, v0

    sub-float/2addr v0, v2

    const/high16 v1, 0x40800000    # 4.0f

    sub-float v1, v0, v1

    goto :goto_88

    :cond_19
    const/high16 v3, 0x40a00000    # 5.0f

    const/high16 v4, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v3

    if-gez v0, :cond_29

    .line 255
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v2, v2, v0

    sub-float/2addr v0, v2

    sub-float v1, v0, v4

    goto :goto_88

    .line 257
    :cond_29
    iget-byte v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    const/4 v2, 0x1

    if-ne v0, v2, :cond_54

    const v0, 0x3e92ca58    # 0.2867f

    .line 258
    iget v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v2, v2, v0

    const v0, 0x3ec75f70    # 0.3894f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    const v0, 0x3d271de7    # 0.0408f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    int-to-float v3, v3

    mul-float v3, v3, v4

    mul-float v3, v3, v0

    sub-float/2addr v2, v3

    const v0, 0x3c4a57a8    # 0.01235f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    mul-float v3, v3, v0

    sub-float/2addr v2, v3

    const v0, 0x417c4396

    goto :goto_79

    :cond_54
    const v0, 0x3ea31f8a    # 0.3186f

    .line 260
    iget v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v2, v2, v0

    const v0, 0x3e460aa6    # 0.1934f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    const v0, 0x3ca8c155    # 0.0206f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    int-to-float v3, v3

    mul-float v3, v3, v4

    mul-float v3, v3, v0

    sub-float/2addr v2, v3

    const v0, 0x3c5844d0    # 0.0132f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    mul-float v3, v3, v0

    sub-float/2addr v2, v3

    const v0, 0x4183a512

    :goto_79
    sub-float/2addr v2, v0

    const/high16 v0, 0x41a00000    # 20.0f

    cmpg-float v3, v2, v0

    if-gez v3, :cond_82

    const/high16 v2, 0x41a00000    # 20.0f

    :cond_82
    cmpl-float v0, v2, v1

    if-lez v0, :cond_87

    goto :goto_88

    :cond_87
    move v1, v2

    :goto_88
    return v1
.end method

.method private static getShape(FFBI)F
    .registers 13

    const/high16 v0, 0x41e00000    # 28.0f

    const/16 v1, 0x3b

    const/16 v2, 0x27

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x41b80000    # 23.0f

    const/4 v5, 0x2

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne p2, v8, :cond_65

    if-gt p3, v2, :cond_2d

    const/high16 p2, 0x41300000    # 11.0f

    cmpg-float p3, p0, p2

    if-gez p3, :cond_19

    goto :goto_6d

    :cond_19
    cmpl-float p2, p0, p2

    if-ltz p2, :cond_22

    cmpg-float p2, p0, v3

    if-gez p2, :cond_22

    goto :goto_79

    :cond_22
    cmpl-float p2, p0, v3

    if-ltz p2, :cond_87

    const/high16 p2, 0x41d80000    # 27.0f

    cmpg-float p0, p0, p2

    if-gez p0, :cond_87

    :goto_2c
    goto :goto_85

    :cond_2d
    if-gt p3, v1, :cond_48

    const/high16 p2, 0x41400000    # 12.0f

    cmpg-float p3, p0, p2

    if-gez p3, :cond_36

    goto :goto_6d

    :cond_36
    cmpl-float p2, p0, p2

    if-ltz p2, :cond_3f

    cmpg-float p2, p0, v4

    if-gez p2, :cond_3f

    goto :goto_79

    :cond_3f
    cmpl-float p2, p0, v4

    if-ltz p2, :cond_87

    cmpg-float p0, p0, v0

    if-gez p0, :cond_87

    goto :goto_85

    :cond_48
    const/high16 p2, 0x41600000    # 14.0f

    cmpg-float p3, p0, p2

    if-gez p3, :cond_4f

    goto :goto_6d

    :cond_4f
    const/high16 p3, 0x41c80000    # 25.0f

    cmpl-float p2, p0, p2

    if-ltz p2, :cond_5a

    cmpg-float p2, p0, p3

    if-gez p2, :cond_5a

    goto :goto_79

    :cond_5a
    cmpl-float p2, p0, p3

    if-ltz p2, :cond_87

    const/high16 p2, 0x41f00000    # 30.0f

    cmpg-float p0, p0, p2

    if-gez p0, :cond_87

    goto :goto_2c

    :cond_65
    if-gt p3, v2, :cond_89

    const/high16 p2, 0x41a80000    # 21.0f

    cmpg-float p3, p0, p2

    if-gez p3, :cond_6f

    :goto_6d
    const/4 p0, 0x0

    goto :goto_c2

    :cond_6f
    const/high16 p3, 0x420c0000    # 35.0f

    cmpl-float p2, p0, p2

    if-ltz p2, :cond_7b

    cmpg-float p2, p0, p3

    if-gez p2, :cond_7b

    :goto_79
    const/4 p0, 0x1

    goto :goto_c2

    :cond_7b
    cmpl-float p2, p0, p3

    if-ltz p2, :cond_87

    const/high16 p2, 0x42200000    # 40.0f

    cmpg-float p0, p0, p2

    if-gez p0, :cond_87

    :goto_85
    const/4 p0, 0x2

    goto :goto_c2

    :cond_87
    const/4 p0, 0x3

    goto :goto_c2

    :cond_89
    if-gt p3, v1, :cond_a6

    cmpg-float p2, p0, v3

    if-gez p2, :cond_90

    goto :goto_6d

    :cond_90
    const/high16 p2, 0x42100000    # 36.0f

    cmpl-float p3, p0, v3

    if-ltz p3, :cond_9b

    cmpg-float p3, p0, p2

    if-gez p3, :cond_9b

    goto :goto_79

    :cond_9b
    cmpl-float p2, p0, p2

    if-ltz p2, :cond_87

    const/high16 p2, 0x42240000    # 41.0f

    cmpg-float p0, p0, p2

    if-gez p0, :cond_87

    goto :goto_2c

    :cond_a6
    cmpg-float p2, p0, v4

    if-gez p2, :cond_ab

    goto :goto_6d

    :cond_ab
    const/high16 p2, 0x42140000    # 37.0f

    cmpl-float p3, p0, v4

    if-ltz p3, :cond_b6

    cmpg-float p3, p0, p2

    if-gez p3, :cond_b6

    goto :goto_79

    :cond_b6
    cmpl-float p2, p0, p2

    if-ltz p2, :cond_87

    const/high16 p2, 0x42280000    # 42.0f

    cmpg-float p0, p0, p2

    if-gez p0, :cond_87

    goto/16 :goto_2c

    :goto_c2
    const/high16 p2, 0x41940000    # 18.5f

    cmpg-float p3, p1, p2

    if-gez p3, :cond_ca

    const/4 p1, 0x0

    goto :goto_e1

    :cond_ca
    const/high16 p3, 0x41c00000    # 24.0f

    cmpl-float p2, p1, p2

    if-ltz p2, :cond_d6

    cmpg-float p2, p1, p3

    if-gez p2, :cond_d6

    const/4 p1, 0x1

    goto :goto_e1

    :cond_d6
    cmpl-float p2, p1, p3

    if-ltz p2, :cond_e0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_e0

    const/4 p1, 0x2

    goto :goto_e1

    :cond_e0
    const/4 p1, 0x3

    :goto_e1
    const/4 p2, -0x1

    if-eqz p0, :cond_101

    if-eq p0, v8, :cond_fb

    if-eq p0, v5, :cond_f2

    if-eq p0, v6, :cond_ec

    :goto_ea
    const/4 v5, 0x0

    goto :goto_108

    :cond_ec
    if-nez p1, :cond_ef

    :goto_ee
    goto :goto_f4

    :cond_ef
    if-ne p1, v8, :cond_f9

    goto :goto_ee

    :cond_f2
    if-nez p1, :cond_f6

    :goto_f4
    const/4 v5, 0x1

    goto :goto_108

    :cond_f6
    if-ne p1, v8, :cond_f9

    goto :goto_ee

    :cond_f9
    const/4 v5, 0x3

    goto :goto_108

    :cond_fb
    if-nez p1, :cond_fe

    goto :goto_103

    :cond_fe
    if-ne p1, v8, :cond_108

    goto :goto_ea

    :cond_101
    if-nez p1, :cond_105

    :goto_103
    const/4 v5, -0x1

    goto :goto_108

    :cond_105
    if-ne p1, v8, :cond_108

    goto :goto_ea

    :cond_108
    :goto_108
    int-to-float p0, v5

    return p0
.end method


# virtual methods
.method public getAge()I
    .registers 2

    .line 115
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    return v0
.end method

.method public getBFR()F
    .registers 5

    .line 169
    invoke-direct {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBFR_Raw()F

    move-result v0

    const/high16 v1, 0x40a00000    # 5.0f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_c

    const/high16 v0, 0x40a00000    # 5.0f

    :cond_c
    const/high16 v1, 0x42340000    # 45.0f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_14

    const/high16 v0, 0x42340000    # 45.0f

    .line 176
    :cond_14
    new-instance v1, Ljava/math/BigDecimal;

    float-to-double v2, v0

    invoke-direct {v1, v2, v3}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v0, 0x2

    const/4 v2, 0x4

    .line 177
    invoke-virtual {v1, v0, v2}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->floatValue()F

    move-result v0

    return v0
.end method

.method public getBM()F
    .registers 3

    .line 423
    iget-byte v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    .line 424
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    const v1, 0x3f451eb8    # 0.77f

    goto :goto_10

    .line 426
    :cond_b
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    const v1, 0x3f3c28f6    # 0.735f

    :goto_10
    mul-float v0, v0, v1

    return v0
.end method

.method public getBMI()F
    .registers 3

    .line 122
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v1, v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    mul-float v0, v0, v1

    return v0
.end method

.method public getBMR()F
    .registers 5

    .line 345
    iget-byte v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1f

    const v0, 0x415b3333    # 13.7f

    .line 346
    iget v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v2, v2, v0

    const/high16 v0, 0x40a00000    # 5.0f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    const v0, 0x40d9999a    # 6.8f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    int-to-float v3, v3

    mul-float v3, v3, v0

    sub-float/2addr v2, v3

    const/high16 v0, 0x42840000    # 66.0f

    goto :goto_3a

    :cond_1f
    const v0, 0x4119999a    # 9.6f

    .line 348
    iget v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v2, v2, v0

    const v0, 0x3fe66666    # 1.8f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    const v0, 0x40966666    # 4.7f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    int-to-float v3, v3

    mul-float v3, v3, v0

    sub-float/2addr v2, v3

    const v0, 0x4423c000    # 655.0f

    :goto_3a
    add-float/2addr v2, v0

    .line 351
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v2, v2

    invoke-direct {v0, v2, v3}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v2, 0x4

    .line 352
    invoke-virtual {v0, v1, v2}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->floatValue()F

    move-result v0

    return v0
.end method

.method public getBW()F
    .registers 3

    .line 397
    iget-byte v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    invoke-static {v0, v1}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBW(BF)F

    move-result v0

    return v0
.end method

.method public getBodyAge()I
    .registers 7

    .line 374
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    const/16 v1, 0x50

    const/16 v2, 0x11

    if-le v0, v2, :cond_63

    .line 376
    iget-byte v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    const/4 v3, 0x1

    const/high16 v4, 0x3f800000    # 1.0f

    if-ne v2, v3, :cond_33

    const v2, -0x40c0be0e    # -0.7471f

    .line 377
    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v3, v3, v2

    const v2, 0x3f6a8588    # 0.9161f

    iget v5, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v5, v5, v2

    add-float/2addr v3, v5

    const v2, 0x3ed63886    # 0.4184f

    int-to-float v0, v0

    mul-float v0, v0, v4

    mul-float v0, v0, v2

    add-float/2addr v3, v0

    const v0, 0x3d53c361    # 0.0517f

    iget v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    mul-float v2, v2, v0

    add-float/2addr v3, v2

    const v0, 0x4258e824

    goto :goto_56

    :cond_33
    const v2, -0x40711687    # -1.1165f

    .line 379
    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v3, v3, v2

    const v2, 0x3fca0903    # 1.5784f

    iget v5, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v5, v5, v2

    add-float/2addr v3, v5

    const v2, 0x3eec49ba    # 0.4615f

    int-to-float v0, v0

    mul-float v0, v0, v4

    mul-float v0, v0, v2

    add-float/2addr v3, v0

    const v0, 0x3d29fbe7    # 0.0415f

    iget v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    mul-float v2, v2, v0

    add-float/2addr v3, v2

    const v0, 0x42a68275

    :goto_56
    add-float/2addr v3, v0

    float-to-int v0, v3

    const/16 v2, 0x12

    if-ge v0, v2, :cond_5e

    const/16 v0, 0x12

    :cond_5e
    if-le v0, v1, :cond_61

    goto :goto_64

    :cond_61
    move v1, v0

    goto :goto_64

    :cond_63
    const/4 v1, 0x0

    :goto_64
    return v1
.end method

.method public getFC()F
    .registers 5

    .line 444
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBW()F

    move-result v0

    .line 445
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getMC()F

    move-result v1

    .line 446
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getWC()F

    move-result v2

    .line 449
    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    cmpg-float v0, v3, v0

    if-gez v0, :cond_14

    sub-float/2addr v2, v1

    goto :goto_38

    .line 452
    :cond_14
    iget-byte v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    const/4 v2, 0x1

    if-ne v0, v2, :cond_28

    const v0, 0x3e19999a    # 0.15f

    add-float/2addr v3, v1

    mul-float v3, v3, v0

    .line 453
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getFM()F

    move-result v0

    sub-float/2addr v3, v0

    const v0, 0x3f59999a    # 0.85f

    goto :goto_36

    :cond_28
    const v0, 0x3e4ccccd    # 0.2f

    add-float/2addr v3, v1

    mul-float v3, v3, v0

    .line 455
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getFM()F

    move-result v0

    sub-float/2addr v3, v0

    const v0, 0x3f4ccccd    # 0.8f

    :goto_36
    div-float v2, v3, v0

    :goto_38
    return v2
.end method

.method public getFM()F
    .registers 3

    .line 129
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBFR()F

    move-result v0

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v0, v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public getH()F
    .registers 2

    .line 107
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    return v0
.end method

.method public getLBM()F
    .registers 3

    .line 498
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getFM()F

    move-result v0

    .line 499
    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    sub-float/2addr v1, v0

    return v1
.end method

.method public getMC()F
    .registers 3

    .line 435
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBM()F

    move-result v0

    .line 436
    invoke-direct {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getSLM_Raw()F

    move-result v1

    sub-float/2addr v0, v1

    return v0
.end method

.method public getMSW()F
    .registers 5

    .line 322
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getFM()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-direct {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getSLM_Raw()F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40800000    # 4.0f

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v3, v0, v2

    if-gez v3, :cond_17

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_1d

    :cond_17
    cmpl-float v2, v0, v1

    if-lez v2, :cond_1d

    const/high16 v0, 0x40800000    # 4.0f

    :cond_1d
    :goto_1d
    return v0
.end method

.method public getOD()F
    .registers 3

    .line 468
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBW()F

    move-result v0

    .line 469
    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    sub-float/2addr v1, v0

    div-float/2addr v1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float v1, v1, v0

    return v1
.end method

.method public getPM()F
    .registers 3

    .line 476
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    const/16 v1, 0x11

    if-le v0, v1, :cond_10

    .line 477
    invoke-direct {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getSLM_Raw()F

    move-result v0

    .line 478
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getTF()F

    move-result v1

    sub-float/2addr v0, v1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public getPMPercent()F
    .registers 5

    .line 487
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getPM()F

    move-result v0

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    div-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    .line 489
    new-instance v1, Ljava/math/BigDecimal;

    float-to-double v2, v0

    invoke-direct {v1, v2, v3}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v0, 0x1

    const/4 v2, 0x4

    .line 490
    invoke-virtual {v1, v0, v2}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->floatValue()F

    move-result v0

    return v0
.end method

.method public getSLM()F
    .registers 5

    .line 294
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getSMM()F

    move-result v0

    .line 295
    new-instance v1, Ljava/math/BigDecimal;

    float-to-double v2, v0

    invoke-direct {v1, v2, v3}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v0, 0x2

    const/4 v2, 0x4

    .line 296
    invoke-virtual {v1, v0, v2}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->floatValue()F

    move-result v0

    return v0
.end method

.method public getSLMPercent(F)F
    .registers 5

    const/high16 v0, 0x42c80000    # 100.0f

    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-nez v1, :cond_e

    .line 308
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getSLM()F

    move-result p1

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    goto :goto_10

    .line 310
    :cond_e
    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    :goto_10
    div-float/2addr p1, v1

    mul-float p1, p1, v0

    .line 313
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v1, p1

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p1, 0x2

    const/4 v1, 0x4

    .line 314
    invoke-virtual {v0, p1, v1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->floatValue()F

    move-result p1

    return p1
.end method

.method public getSMM()F
    .registers 4

    .line 277
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    const v1, 0x3e83bcd3    # 0.2573f

    mul-float v0, v0, v1

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    const v2, 0x3e32b021    # 0.1745f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    int-to-float v1, v1

    const v2, 0x3c83e426    # 0.0161f

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    iget-byte v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    int-to-float v1, v1

    const v2, 0x401b5254    # 2.4269f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    const v2, 0x3c8b4396    # 0.017f

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    const v1, 0x41a1bb64

    sub-float/2addr v0, v1

    const/high16 v1, 0x41a00000    # 20.0f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_35

    const/high16 v0, 0x41a00000    # 20.0f

    :cond_35
    const/high16 v1, 0x428c0000    # 70.0f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_3d

    const/high16 v0, 0x428c0000    # 70.0f

    :cond_3d
    return v0
.end method

.method public getScore()F
    .registers 8

    .line 773
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    iget-byte v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBFR()F

    move-result v4

    invoke-direct {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getSLM_Raw()F

    move-result v5

    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getVFR()F

    move-result v6

    invoke-static/range {v0 .. v6}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calScore(FFBIFFF)F

    move-result v0

    return v0
.end method

.method public getSex()B
    .registers 2

    .line 111
    iget-byte v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    return v0
.end method

.method public getShape()F
    .registers 5

    .line 633
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBFR()F

    move-result v0

    .line 634
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBMI()F

    move-result v1

    .line 636
    iget-byte v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    invoke-static {v0, v1, v2, v3}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getShape(FFBI)F

    move-result v0

    return v0
.end method

.method public getTF()F
    .registers 3

    .line 213
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    const/16 v1, 0x11

    if-le v0, v1, :cond_12

    .line 214
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getTFR()F

    move-result v0

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v0, v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public getTFR()F
    .registers 7

    .line 224
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    const/16 v1, 0x11

    if-le v0, v1, :cond_7b

    .line 227
    iget-byte v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    const/4 v2, 0x1

    const/high16 v3, 0x42c80000    # 100.0f

    const/high16 v4, 0x3f800000    # 1.0f

    if-ne v1, v2, :cond_33

    const v1, 0x3dc04ea5    # 0.0939f

    .line 228
    iget v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v2, v2, v1

    const v1, 0x3ec068dc    # 0.3758f

    iget v5, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v1, v1, v5

    add-float/2addr v2, v1

    const v1, 0x3b51b717    # 0.0032f

    int-to-float v0, v0

    mul-float v0, v0, v4

    mul-float v0, v0, v1

    sub-float/2addr v2, v0

    const v0, 0x3be2eb1c    # 0.006925f

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    mul-float v1, v1, v0

    sub-float/2addr v2, v1

    const v0, 0x3dc6a7f0    # 0.097f

    goto :goto_56

    :cond_33
    const v1, 0x3db39c0f    # 0.0877f

    .line 230
    iget v2, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v2, v2, v1

    const v1, 0x3e9837b5    # 0.2973f

    iget v5, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v1, v1, v5

    add-float/2addr v2, v1

    const v1, 0x3c51b717    # 0.0128f

    int-to-float v0, v0

    mul-float v0, v0, v4

    mul-float v0, v0, v1

    add-float/2addr v2, v0

    const v0, 0x3bc5974e    # 0.00603f

    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    mul-float v1, v1, v0

    sub-float/2addr v2, v1

    const v0, 0x3f047ae1    # 0.5175f

    :goto_56
    add-float/2addr v2, v0

    div-float/2addr v2, v5

    mul-float v2, v2, v3

    const/high16 v0, 0x41a00000    # 20.0f

    cmpg-float v1, v2, v0

    if-gez v1, :cond_62

    const/high16 v2, 0x41a00000    # 20.0f

    :cond_62
    const/high16 v0, 0x42aa0000    # 85.0f

    cmpl-float v1, v2, v0

    if-lez v1, :cond_6a

    const/high16 v2, 0x42aa0000    # 85.0f

    .line 240
    :cond_6a
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v1, v2

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v1, 0x2

    const/4 v2, 0x4

    .line 241
    invoke-virtual {v0, v1, v2}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->floatValue()F

    move-result v0

    return v0

    :cond_7b
    const/4 v0, 0x0

    return v0
.end method

.method public getVFR()F
    .registers 7

    .line 185
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Age:I

    const/high16 v1, 0x426c0000    # 59.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v3, 0x11

    if-le v0, v3, :cond_70

    .line 187
    iget-byte v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Sex:B

    const/4 v4, 0x1

    if-ne v3, v4, :cond_33

    const v3, -0x41770a3d    # -0.2675f

    .line 188
    iget v4, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v4, v4, v3

    const v3, 0x3ed70a3d    # 0.42f

    iget v5, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v5, v5, v3

    add-float/2addr v4, v5

    const v3, 0x3e15b574    # 0.1462f

    int-to-float v0, v0

    mul-float v0, v0, v2

    mul-float v0, v0, v3

    add-float/2addr v4, v0

    const v0, 0x3c4985f0    # 0.0123f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    mul-float v3, v3, v0

    add-float/2addr v4, v3

    const v0, 0x415fcb29

    goto :goto_56

    :cond_33
    const v3, -0x41d6f007    # -0.1651f

    .line 190
    iget v4, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->H:F

    mul-float v4, v4, v3

    const v3, 0x3e868db9    # 0.2628f

    iget v5, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    mul-float v5, v5, v3

    add-float/2addr v4, v5

    const v3, 0x3d84ea4b    # 0.0649f

    int-to-float v0, v0

    mul-float v0, v0, v2

    mul-float v0, v0, v3

    add-float/2addr v4, v0

    const v0, 0x3b1d4952    # 0.0024f

    iget v3, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    mul-float v3, v3, v0

    add-float/2addr v4, v3

    const v0, 0x41458312

    :goto_56
    add-float/2addr v4, v0

    float-to-int v0, v4

    int-to-float v0, v0

    sub-float/2addr v4, v0

    const/high16 v3, 0x3f000000    # 0.5f

    cmpg-float v4, v4, v3

    if-gez v4, :cond_61

    goto :goto_62

    :cond_61
    add-float/2addr v0, v3

    :goto_62
    cmpg-float v3, v0, v2

    if-gez v3, :cond_69

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_71

    :cond_69
    cmpl-float v2, v0, v1

    if-lez v2, :cond_6e

    goto :goto_71

    :cond_6e
    move v1, v0

    goto :goto_71

    :cond_70
    const/4 v1, 0x0

    :goto_71
    return v1
.end method

.method public getWC()F
    .registers 3

    .line 414
    invoke-virtual {p0}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBW()F

    move-result v0

    .line 415
    iget v1, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Wt:F

    sub-float/2addr v0, v1

    return v0
.end method

.method public getZ()F
    .registers 2

    .line 49
    iget v0, p0, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->Z:F

    return v0
.end method
