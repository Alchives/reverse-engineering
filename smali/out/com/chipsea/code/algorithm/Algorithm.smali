.class public Lcom/chipsea/code/algorithm/Algorithm;
.super Ljava/lang/Object;
.source "Algorithm.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calOD(FFB)F
    .registers 3

    .line 24
    invoke-static {p2, p0}, Lcom/chipsea/code/algorithm/Algorithm;->getBW(BF)F

    move-result p0

    sub-float/2addr p1, p0

    div-float/2addr p1, p0

    const/high16 p0, 0x42c80000    # 100.0f

    mul-float p1, p1, p0

    return p1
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

.method public static getCalAge(Lcom/chipsea/mode/RoleInfo;I)I
    .registers 2

    if-nez p1, :cond_a

    .line 48
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result p1

    :cond_a
    return p1
.end method

.method public static getCalHeight(Lcom/chipsea/mode/RoleInfo;I)I
    .registers 2

    if-nez p1, :cond_6

    .line 38
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p1

    :cond_6
    return p1
.end method

.method public static getCalSex(Lcom/chipsea/mode/RoleInfo;I)Ljava/lang/String;
    .registers 2

    if-lez p1, :cond_b

    const/4 p0, 0x1

    if-ne p1, p0, :cond_8

    const-string p0, "\u7537"

    goto :goto_a

    :cond_8
    const-string p0, "\u5973"

    :goto_a
    return-object p0

    .line 44
    :cond_b
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getOd(FF)F
    .registers 4

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-nez v1, :cond_6

    return v0

    :cond_6
    sub-float/2addr p0, p1

    div-float/2addr p0, p1

    const/high16 p1, 0x42c80000    # 100.0f

    mul-float p0, p0, p1

    float-to-double p0, p0

    .line 21
    invoke-static {p0, p1}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOne(D)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public static getProtein(Lcom/chipsea/code/bean/DataBean;Lcom/chipsea/mode/RoleInfo;)F
    .registers 11

    .line 52
    invoke-virtual {p0}, Lcom/chipsea/code/bean/DataBean;->getAge()I

    move-result v0

    const/16 v1, 0x11

    if-le v0, v1, :cond_3d

    .line 55
    invoke-virtual {p0}, Lcom/chipsea/code/bean/DataBean;->getHeight()I

    move-result v0

    invoke-static {p1, v0}, Lcom/chipsea/code/algorithm/Algorithm;->getCalHeight(Lcom/chipsea/mode/RoleInfo;I)I

    move-result v0

    .line 56
    invoke-virtual {p0}, Lcom/chipsea/code/bean/DataBean;->getSex()I

    move-result v1

    invoke-static {p1, v1}, Lcom/chipsea/code/algorithm/Algorithm;->getCalSex(Lcom/chipsea/mode/RoleInfo;I)Ljava/lang/String;

    move-result-object v1

    .line 57
    invoke-virtual {p0}, Lcom/chipsea/code/bean/DataBean;->getAge()I

    move-result v2

    invoke-static {p1, v2}, Lcom/chipsea/code/algorithm/Algorithm;->getCalAge(Lcom/chipsea/mode/RoleInfo;I)I

    move-result v7

    const-string p1, "\u5973"

    .line 58
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    int-to-byte v6, p1

    .line 59
    new-instance p1, Lcom/chipsea/code/algorithm/CsAlgoBuilder;

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/chipsea/code/bean/DataBean;->getWeight()F

    move-result v5

    invoke-virtual {p0}, Lcom/chipsea/code/bean/DataBean;->getR1()F

    move-result v8

    move-object v3, p1

    invoke-direct/range {v3 .. v8}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;-><init>(FFBIF)V

    .line 60
    invoke-virtual {p1}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getPMPercent()F

    move-result p0

    return p0

    :cond_3d
    const/4 p0, 0x0

    return p0
.end method
