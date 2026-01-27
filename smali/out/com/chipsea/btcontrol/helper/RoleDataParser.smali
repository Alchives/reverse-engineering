.class public Lcom/chipsea/btcontrol/helper/RoleDataParser;
.super Ljava/lang/Object;
.source "RoleDataParser.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RoleDataParser"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fatParse(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Lcom/chipsea/mode/RoleInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/chipsea/btcontrol/helper/RoleDataItemParam;",
            ">;"
        }
    .end annotation

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 50
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapAxunge(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapMuscle(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    invoke-static {p0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapViscera(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapBone(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapWater(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapMetabolism(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapAxungeCorpulent(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapAxungdProtein(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapThinWeight(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapAxungeBodyAge(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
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

.method public static getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 3

    if-eqz p1, :cond_16

    .line 174
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAge()I

    move-result v0

    if-nez v0, :cond_11

    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result p0

    goto :goto_15

    :cond_11
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAge()I

    move-result p0

    :goto_15
    return p0

    .line 176
    :cond_16
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getCalHeight(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 3

    .line 191
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getHeight()I

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p0

    goto :goto_f

    :cond_b
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getHeight()I

    move-result p0

    :goto_f
    return p0
.end method

.method public static getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;
    .registers 3

    .line 182
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getHeight()I

    move-result v0

    if-lez v0, :cond_13

    .line 183
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSex()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_10

    const-string p0, "\u7537"

    goto :goto_12

    :cond_10
    const-string p0, "\u5973"

    :goto_12
    return-object p0

    .line 185
    :cond_13
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getOd(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)F
    .registers 4

    .line 376
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result p1

    .line 378
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getBw()F

    move-result p0

    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-nez v1, :cond_e

    return v0

    :cond_e
    sub-float/2addr p1, p0

    div-float/2addr p1, p0

    const/high16 p0, 0x42c80000    # 100.0f

    mul-float p1, p1, p0

    float-to-double p0, p1

    .line 383
    invoke-static {p0, p1}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOne(D)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public static getProtein(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)F
    .registers 10

    .line 408
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getAge()I

    move-result v0

    const/16 v1, 0x11

    if-le v0, v1, :cond_31

    .line 411
    invoke-static {p1, p0}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalHeight(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v0

    .line 412
    invoke-static {p1, p0}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v1

    .line 413
    invoke-static {p1, p0}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v6

    const-string p1, "\u5973"

    .line 414
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    int-to-byte v5, p1

    .line 415
    new-instance p1, Lcom/chipsea/code/algorithm/CsAlgoBuilder;

    int-to-float v3, v0

    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v4

    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getR1()F

    move-result v7

    move-object v2, p1

    invoke-direct/range {v2 .. v7}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;-><init>(FFBIF)V

    .line 416
    invoke-virtual {p1}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getPMPercent()F

    move-result p0

    return p0

    :cond_31
    const/4 p0, 0x0

    return p0
.end method

.method public static getThinWeight(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)F
    .registers 3

    .line 398
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "++weight+"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "++axunge+"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "RoleDataParser"

    invoke-static {v0, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result p1

    .line 402
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p0

    mul-float p1, p1, v0

    float-to-double p0, p1

    .line 404
    invoke-static {p0, p1}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOne(D)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    return p0
.end method

.method public static judgeRlAndBw(Lcom/chipsea/mode/RoleDataInfo;)Z
    .registers 2

    .line 79
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getR1()F

    move-result p0

    const/4 v0, 0x0

    cmpl-float p0, p0, v0

    if-lez p0, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private static mapAxungdProtein(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 7

    .line 287
    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "\u5973"

    .line 288
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x1

    xor-int/2addr p2, v0

    int-to-byte p2, p2

    .line 289
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v3

    invoke-static {v1, p2, v2, v3}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calPM(FBFF)F

    move-result p2

    invoke-static {p2}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result p2

    .line 290
    new-instance v1, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 291
    invoke-virtual {v1, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 292
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->item_protein_icon:I

    invoke-virtual {v1, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 293
    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportProtein:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 294
    invoke-virtual {v1, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 295
    invoke-static {p2}, Lcom/chipsea/code/util/StandardUtil;->getProteinLevel(F)I

    move-result p1

    .line 296
    invoke-virtual {v1, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    const/4 v2, 0x0

    cmpl-float v2, p2, v2

    if-nez v2, :cond_4a

    .line 297
    sget p2, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_4e

    :cond_4a
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    :goto_4e
    invoke-virtual {v1, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    if-eq p1, v0, :cond_70

    const/4 p0, 0x2

    if-eq p1, p0, :cond_65

    const/4 p0, 0x3

    if-eq p1, p0, :cond_5a

    goto :goto_7a

    .line 308
    :cond_5a
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportHigh:I

    invoke-virtual {v1, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 309
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v1, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_7a

    .line 304
    :cond_65
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    invoke-virtual {v1, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 305
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v1, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_7a

    .line 300
    :cond_70
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportLow:I

    invoke-virtual {v1, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 301
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard1:I

    invoke-virtual {v1, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_7a
    return-object v1
.end method

.method private static mapAxunge(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 6

    .line 514
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 515
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 516
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->item_fat_icon:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 517
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportAxunge:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 518
    invoke-static {p2, p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getAxungeLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result p2

    .line 519
    invoke-virtual {v0, p2}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    .line 520
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2d

    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_39

    .line 521
    :cond_2d
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result p0

    invoke-static {p0}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    .line 520
    :goto_39
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    const/4 p0, 0x1

    if-eq p2, p0, :cond_6a

    const/4 p0, 0x2

    if-eq p2, p0, :cond_5f

    const/4 p0, 0x3

    if-eq p2, p0, :cond_54

    const/4 p0, 0x4

    if-eq p2, p0, :cond_49

    goto :goto_74

    .line 536
    :cond_49
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportObesity:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 537
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard4:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_74

    .line 532
    :cond_54
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportExtraBaggage:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 533
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_74

    .line 528
    :cond_5f
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 529
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_74

    .line 524
    :cond_6a
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportSlim:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 525
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard1:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_74
    return-object v0
.end method

.method private static mapAxungeBodyAge(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 7

    .line 241
    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalHeight(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v0

    .line 242
    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v1

    .line 243
    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p2

    const-string v2, "\u5973"

    .line 244
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    int-to-float v0, v0

    .line 245
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v3

    invoke-static {v0, v2, v1, p2, v3}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calBodyAge(FFBIF)I

    move-result p2

    .line 246
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 247
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 248
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->item_body_age_icon:I

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 249
    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportBodyAge:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 250
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 251
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 252
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 253
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    return-object v0
.end method

.method private static mapAxungeCorpulent(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 7

    .line 130
    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalHeight(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v0

    .line 131
    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v1

    .line 132
    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p2

    const-string v2, "\u5973"

    .line 133
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    int-to-float v0, v0

    .line 134
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v3

    invoke-static {p1, v0, v3, v1, p2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calOD(Lcom/chipsea/mode/RoleDataInfo;FFBI)F

    move-result p2

    invoke-static {p2}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result p2

    .line 135
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 136
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 137
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->item_corpulent_icon:I

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 138
    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportCorpulent:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 139
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 140
    invoke-static {p2}, Lcom/chipsea/code/util/StandardUtil;->getCorpulentLevel(F)I

    move-result p0

    .line 141
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "level:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "RoleDataParser"

    invoke-static {v1, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    .line 143
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    if-eq p0, v2, :cond_99

    const/4 p1, 0x2

    if-eq p0, p1, :cond_8e

    const/4 p1, 0x3

    if-eq p0, p1, :cond_83

    const/4 p1, 0x4

    if-eq p0, p1, :cond_78

    const/4 p1, 0x5

    if-eq p0, p1, :cond_6d

    goto :goto_a3

    .line 162
    :cond_6d
    sget p0, Lcom/leaone/btcontrol/main/R$string;->corState5:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 163
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard4:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_a3

    .line 158
    :cond_78
    sget p0, Lcom/leaone/btcontrol/main/R$string;->corState4:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 159
    sget p0, Lcom/leaone/btcontrol/main/R$color;->corStandard4:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_a3

    .line 154
    :cond_83
    sget p0, Lcom/leaone/btcontrol/main/R$string;->corState3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 155
    sget p0, Lcom/leaone/btcontrol/main/R$color;->corStandard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_a3

    .line 150
    :cond_8e
    sget p0, Lcom/leaone/btcontrol/main/R$string;->corState2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 151
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_a3

    .line 146
    :cond_99
    sget p0, Lcom/leaone/btcontrol/main/R$string;->corState1:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 147
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_a3
    return-object v0
.end method

.method private static mapBMI(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 6

    .line 546
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 547
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 548
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->item_bmi_icon:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 549
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportBmi:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 550
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getBmiLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result v1

    .line 551
    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    .line 552
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-nez v2, :cond_2d

    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_35

    :cond_2d
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    :goto_35
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    const/4 p0, 0x1

    if-eq v1, p0, :cond_66

    const/4 p0, 0x2

    if-eq v1, p0, :cond_5b

    const/4 p0, 0x3

    if-eq v1, p0, :cond_50

    const/4 p0, 0x4

    if-eq v1, p0, :cond_45

    goto :goto_70

    .line 567
    :cond_45
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportObesity:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 568
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard4:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_70

    .line 563
    :cond_50
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportExtraBaggage:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 564
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_70

    .line 559
    :cond_5b
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 560
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_70

    .line 555
    :cond_66
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportSlim:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 556
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard1:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_70
    return-object v0
.end method

.method private static mapBodyAge(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 4

    .line 229
    new-instance p2, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {p2}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 230
    invoke-virtual {p2, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 231
    sget v0, Lcom/leaone/btcontrol/main/R$mipmap;->item_body_age_icon:I

    invoke-virtual {p2, v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 232
    sget v0, Lcom/leaone/btcontrol/main/R$string;->reportBodyAge:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 233
    invoke-virtual {p2, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 234
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result p0

    float-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 235
    invoke-virtual {p2, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 236
    invoke-virtual {p2, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    return-object p2
.end method

.method private static mapBone(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 9

    .line 423
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 424
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 425
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->item_bone_icon:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 426
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportBone:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v4

    invoke-virtual {v4}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v4

    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 427
    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 428
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getBoneLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p2

    .line 429
    invoke-virtual {v0, p2}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    .line 430
    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result p1

    const-string v3, ""

    invoke-virtual {v1, p1, v3, v2}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p1

    .line 431
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    if-eq p2, v2, :cond_70

    const/4 p1, 0x2

    if-eq p2, p1, :cond_65

    const/4 p1, 0x3

    if-eq p2, p1, :cond_4d

    goto :goto_7a

    .line 442
    :cond_4d
    invoke-static {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result p0

    if-eqz p0, :cond_5a

    sget p0, Lcom/leaone/btcontrol/main/R$string;->nice_tips:I

    goto :goto_5c

    :cond_5a
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportHigh:I

    :goto_5c
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 444
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_7a

    .line 438
    :cond_65
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 439
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_7a

    .line 434
    :cond_70
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportLow:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 435
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard1:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_7a
    return-object v0
.end method

.method private static mapCorpulent(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 8

    .line 87
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 88
    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalHeight(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v1

    .line 89
    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v2

    .line 90
    invoke-static {p2, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p2

    const-string v3, "\u5973"

    .line 91
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    int-to-float v1, v1

    .line 92
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v4

    invoke-static {p1, v1, v4, v2, p2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->calOD(Lcom/chipsea/mode/RoleDataInfo;FFBI)F

    move-result p2

    invoke-static {p2}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result p2

    .line 93
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 94
    sget p1, Lcom/leaone/btcontrol/main/R$mipmap;->item_corpulent_icon:I

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 95
    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportCorpulent:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 96
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 97
    invoke-static {p2}, Lcom/chipsea/code/util/StandardUtil;->getCorpulentLevel(F)I

    move-result p0

    .line 98
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "level:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "RoleDataParser"

    invoke-static {v1, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    .line 101
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    if-eq p0, v3, :cond_99

    const/4 p1, 0x2

    if-eq p0, p1, :cond_8e

    const/4 p1, 0x3

    if-eq p0, p1, :cond_83

    const/4 p1, 0x4

    if-eq p0, p1, :cond_78

    const/4 p1, 0x5

    if-eq p0, p1, :cond_6d

    goto :goto_a3

    .line 120
    :cond_6d
    sget p0, Lcom/leaone/btcontrol/main/R$string;->corState5:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 121
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard4:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_a3

    .line 116
    :cond_78
    sget p0, Lcom/leaone/btcontrol/main/R$string;->corState4:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 117
    sget p0, Lcom/leaone/btcontrol/main/R$color;->corStandard4:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_a3

    .line 112
    :cond_83
    sget p0, Lcom/leaone/btcontrol/main/R$string;->corState3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 113
    sget p0, Lcom/leaone/btcontrol/main/R$color;->corStandard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_a3

    .line 108
    :cond_8e
    sget p0, Lcom/leaone/btcontrol/main/R$string;->corState2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 109
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_a3

    .line 104
    :cond_99
    sget p0, Lcom/leaone/btcontrol/main/R$string;->corState1:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 105
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_a3
    return-object v0
.end method

.method private static mapMetabolism(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 9

    .line 318
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 319
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 320
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->item_metabolism_icon:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 321
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportMetabolism:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    sget v4, Lcom/leaone/btcontrol/main/R$string;->metabolismUnit:I

    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 322
    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 323
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p2

    .line 324
    invoke-virtual {v0, p2}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    .line 325
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v1

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-nez v1, :cond_3d

    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_45

    :cond_3d
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    :goto_45
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    if-eq p2, v2, :cond_67

    const/4 p0, 0x2

    if-eq p2, p0, :cond_5c

    const/4 p0, 0x3

    if-eq p2, p0, :cond_51

    goto :goto_71

    .line 336
    :cond_51
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportHigh:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 337
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_71

    .line 332
    :cond_5c
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 333
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_71

    .line 328
    :cond_67
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportLow:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 329
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard1:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_71
    return-object v0
.end method

.method private static mapMuscle(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 6

    .line 485
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 486
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 487
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->item_muscle_icon:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 488
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportMuscle:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 489
    invoke-static {p2, p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMuscleLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result p2

    .line 490
    invoke-virtual {v0, p2}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    .line 491
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2d

    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_39

    .line 492
    :cond_2d
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result p1

    invoke-static {p1}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    .line 491
    :goto_39
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    const/4 p1, 0x1

    if-eq p2, p1, :cond_69

    const/4 p1, 0x2

    if-eq p2, p1, :cond_5e

    const/4 p1, 0x3

    if-eq p2, p1, :cond_46

    goto :goto_73

    .line 503
    :cond_46
    invoke-static {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result p0

    if-eqz p0, :cond_53

    sget p0, Lcom/leaone/btcontrol/main/R$string;->nice_tips:I

    goto :goto_55

    :cond_53
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportHigh:I

    :goto_55
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 505
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_73

    .line 499
    :cond_5e
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 500
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_73

    .line 495
    :cond_69
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportLow:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 496
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard1:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_73
    return-object v0
.end method

.method private static mapProtein(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 5

    .line 258
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 259
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 260
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->item_protein_icon:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 261
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportProtein:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 262
    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 263
    invoke-static {p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getProtein(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)F

    move-result p1

    .line 264
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getProteinLevel(F)I

    move-result p2

    .line 265
    invoke-virtual {v0, p2}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-nez v1, :cond_2d

    .line 266
    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_31

    :cond_2d
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    :goto_31
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    const/4 p0, 0x1

    if-eq p2, p0, :cond_54

    const/4 p0, 0x2

    if-eq p2, p0, :cond_49

    const/4 p0, 0x3

    if-eq p2, p0, :cond_3e

    goto :goto_5e

    .line 277
    :cond_3e
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportHigh:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 278
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_5e

    .line 273
    :cond_49
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 274
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_5e

    .line 269
    :cond_54
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportLow:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 270
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard1:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_5e
    return-object v0
.end method

.method private static mapThinWeight(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 8

    .line 195
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 196
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 197
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->item_thin_weight_icon:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 198
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportThinWeight:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 199
    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 202
    invoke-static {p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->getThinWeight(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)F

    move-result p2

    const/4 v1, 0x0

    cmpl-float v1, p2, v1

    if-nez v1, :cond_3c

    .line 203
    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_46

    :cond_3c
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result p1

    const-string v1, ""

    invoke-static {p0, p2, v1, p1}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue1(Landroid/content/Context;FLjava/lang/String;B)Ljava/lang/String;

    move-result-object p0

    :goto_46
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    .line 204
    invoke-virtual {v0, v4}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 205
    invoke-virtual {v0, v4}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    return-object v0
.end method

.method private static mapViscera(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 6

    .line 454
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 455
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 456
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->item_viscera_icon:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 457
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportViscera:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 458
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getVisceraLevel(Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v1

    .line 459
    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    .line 460
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-nez v2, :cond_2d

    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_35

    :cond_2d
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    :goto_35
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    const/4 p0, 0x1

    if-eq v1, p0, :cond_66

    const/4 p0, 0x2

    if-eq v1, p0, :cond_5b

    const/4 p0, 0x3

    if-eq v1, p0, :cond_50

    const/4 p0, 0x4

    if-eq v1, p0, :cond_45

    goto :goto_70

    .line 475
    :cond_45
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportObesity:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 476
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard4:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_70

    .line 471
    :cond_50
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportExtraBaggage:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 472
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_70

    .line 467
    :cond_5b
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 468
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_70

    .line 463
    :cond_66
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportSlim:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 464
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard1:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_70
    return-object v0
.end method

.method private static mapWater(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 6

    .line 346
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 347
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 348
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->item_water_icon:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 349
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportWater:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    .line 350
    invoke-static {p2, p1}, Lcom/chipsea/code/util/StandardUtil;->getWaterLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p2

    .line 351
    invoke-virtual {v0, p2}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    .line 352
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2d

    sget p1, Lcom/leaone/btcontrol/main/R$string;->reportNoData:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_39

    .line 353
    :cond_2d
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p1

    invoke-static {p1}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result p1

    .line 352
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    :goto_39
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    const/4 p1, 0x1

    if-eq p2, p1, :cond_69

    const/4 p1, 0x2

    if-eq p2, p1, :cond_5e

    const/4 p1, 0x3

    if-eq p2, p1, :cond_46

    goto :goto_73

    .line 364
    :cond_46
    invoke-static {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result p0

    if-eqz p0, :cond_53

    sget p0, Lcom/leaone/btcontrol/main/R$string;->nice_tips:I

    goto :goto_55

    :cond_53
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportHigh:I

    :goto_55
    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 366
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_73

    .line 360
    :cond_5e
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 361
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_73

    .line 356
    :cond_69
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportLow:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 357
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard1:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_73
    return-object v0
.end method

.method public static mapWeight(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;
    .registers 7

    .line 577
    new-instance v0, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    invoke-direct {v0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;-><init>()V

    .line 578
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setDataInfo(Lcom/chipsea/mode/RoleDataInfo;)V

    .line 579
    sget v1, Lcom/leaone/btcontrol/main/R$mipmap;->item_weight_icon:I

    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setIcon(I)V

    .line 580
    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v2

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleWeight()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getScaleProperty()B

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    .line 581
    invoke-virtual {v0, v1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setValue(Ljava/lang/Object;)V

    .line 582
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getWeightLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I

    move-result p1

    .line 583
    invoke-virtual {v0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardLever(I)V

    .line 584
    sget v1, Lcom/leaone/btcontrol/main/R$string;->reportWeight:I

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {p0}, Lcom/chipsea/code/util/StandardUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;

    move-result-object v4

    invoke-virtual {v4}, Lcom/chipsea/code/util/StandardUtil;->getWeightExchangeUnit()I

    move-result v4

    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x0

    aput-object p0, v3, v4

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setName(Ljava/lang/String;)V

    if-eq p1, v2, :cond_77

    const/4 p0, 0x2

    if-eq p1, p0, :cond_6c

    const/4 p0, 0x3

    if-eq p1, p0, :cond_61

    const/4 p0, 0x4

    if-eq p1, p0, :cond_56

    goto :goto_81

    .line 599
    :cond_56
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportObesity:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 600
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard4:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_81

    .line 595
    :cond_61
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportExtraBaggage:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 596
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard3:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_81

    .line 591
    :cond_6c
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportStandard:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 592
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard2:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    goto :goto_81

    .line 587
    :cond_77
    sget p0, Lcom/leaone/btcontrol/main/R$string;->reportSlim:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardName(I)V

    .line 588
    sget p0, Lcom/leaone/btcontrol/main/R$color;->standard1:I

    invoke-virtual {v0, p0}, Lcom/chipsea/btcontrol/helper/RoleDataItemParam;->setStandardColor(I)V

    :goto_81
    return-object v0
.end method

.method public static r1Parse(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/chipsea/mode/RoleDataInfo;",
            "Lcom/chipsea/mode/RoleInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/chipsea/btcontrol/helper/RoleDataItemParam;",
            ">;"
        }
    .end annotation

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 65
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapAxunge(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapMuscle(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 67
    invoke-static {p0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapViscera(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 68
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapBone(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapWater(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapMetabolism(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapCorpulent(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 72
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapProtein(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 73
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapThinWeight(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    invoke-static {p0, p1, p2}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapBodyAge(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public static weightParse(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/chipsea/btcontrol/helper/RoleDataItemParam;",
            ">;"
        }
    .end annotation

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 35
    invoke-static {p0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapWeight(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 36
    invoke-static {p0, p1}, Lcom/chipsea/btcontrol/helper/RoleDataParser;->mapBMI(Landroid/content/Context;Lcom/chipsea/mode/RoleDataInfo;)Lcom/chipsea/btcontrol/helper/RoleDataItemParam;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method
