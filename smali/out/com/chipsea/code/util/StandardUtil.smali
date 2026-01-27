.class public Lcom/chipsea/code/util/StandardUtil;
.super Ljava/lang/Object;
.source "StandardUtil.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "StandardUtil"

.field private static instance:Lcom/chipsea/code/util/StandardUtil;


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    return-void
.end method

.method public static getAxungeCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)F
    .registers 10

    .line 1106
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v0

    .line 1107
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result p0

    .line 1108
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v6

    .line 1109
    invoke-static {p2}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result p1

    const-string p2, "\u5973"

    const-string v1, "\u7537"

    const/16 v2, 0x3c

    const/16 v3, 0x3b

    const/16 v4, 0x27

    if-eqz p1, :cond_96

    .line 1110
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5d

    if-gt p0, v4, :cond_3b

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41300000    # 11.0f

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x41d80000    # 27.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1112
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    :cond_3b
    if-gt p0, v3, :cond_4c

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x41b80000    # 23.0f

    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1114
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    :cond_4c
    if-lt p0, v2, :cond_108

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41600000    # 14.0f

    const/high16 v3, 0x41c80000    # 25.0f

    const/high16 v4, 0x41f00000    # 30.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1116
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    .line 1118
    :cond_5d
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_108

    if-gt p0, v4, :cond_74

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41a80000    # 21.0f

    const/high16 v3, 0x420c0000    # 35.0f

    const/high16 v4, 0x42200000    # 40.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1120
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    :cond_74
    if-gt p0, v3, :cond_85

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41b00000    # 22.0f

    const/high16 v3, 0x42100000    # 36.0f

    const/high16 v4, 0x42240000    # 41.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1122
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    :cond_85
    if-lt p0, v2, :cond_108

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41b80000    # 23.0f

    const/high16 v3, 0x42140000    # 37.0f

    const/high16 v4, 0x42280000    # 42.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1124
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    .line 1128
    :cond_96
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_cf

    if-gt p0, v4, :cond_ad

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x41a00000    # 20.0f

    const/high16 v4, 0x41c80000    # 25.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1130
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    :cond_ad
    if-gt p0, v3, :cond_be

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41300000    # 11.0f

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1132
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    :cond_be
    if-lt p0, v2, :cond_108

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41500000    # 13.0f

    const/high16 v3, 0x41c80000    # 25.0f

    const/high16 v4, 0x41f00000    # 30.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1134
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    .line 1136
    :cond_cf
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_108

    if-gt p0, v4, :cond_e6

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41a80000    # 21.0f

    const/high16 v3, 0x42040000    # 33.0f

    const/high16 v4, 0x421c0000    # 39.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1138
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    :cond_e6
    if-gt p0, v3, :cond_f7

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41b80000    # 23.0f

    const/high16 v3, 0x42080000    # 34.0f

    const/high16 v4, 0x42200000    # 40.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1140
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    :cond_f7
    if-lt p0, v2, :cond_108

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41c00000    # 24.0f

    const/high16 v3, 0x42100000    # 36.0f

    const/high16 v4, 0x42280000    # 42.0f

    const/high16 v5, 0x42340000    # 45.0f

    .line 1142
    invoke-static/range {v1 .. v6}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    :cond_108
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method public static getAxungeLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I
    .registers 23

    .line 917
    invoke-static/range {p0 .. p1}, Lcom/chipsea/code/util/StandardUtil;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v0

    .line 918
    invoke-static/range {p0 .. p1}, Lcom/chipsea/code/util/StandardUtil;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result v1

    .line 923
    invoke-virtual/range {p1 .. p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v2

    .line 924
    invoke-static/range {p2 .. p2}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v3

    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v8, 0x41e00000    # 28.0f

    const/high16 v9, 0x41a80000    # 21.0f

    const/high16 v10, 0x41300000    # 11.0f

    const-string v11, "\u5973"

    const-string v12, "\u7537"

    const/high16 v13, 0x41c80000    # 25.0f

    const/high16 v14, 0x41b80000    # 23.0f

    const/high16 v15, 0x41b00000    # 22.0f

    const/16 v4, 0x3c

    const/16 v7, 0x3b

    const/16 v6, 0x27

    const/16 v16, 0x3

    const/16 v17, 0x4

    const/16 v18, 0x2

    const/16 v19, 0x1

    if-eqz v3, :cond_c0

    .line 925
    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_78

    if-gt v1, v6, :cond_50

    cmpg-float v0, v2, v10

    if-gez v0, :cond_43

    return v19

    :cond_43
    cmpg-float v0, v2, v15

    if-gez v0, :cond_48

    return v18

    :cond_48
    const/high16 v0, 0x41d80000    # 27.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_4f

    return v16

    :cond_4f
    return v17

    :cond_50
    if-gt v1, v7, :cond_64

    const/high16 v0, 0x41400000    # 12.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_59

    return v19

    :cond_59
    cmpg-float v0, v2, v14

    if-gez v0, :cond_5e

    return v18

    :cond_5e
    cmpg-float v0, v2, v8

    if-gez v0, :cond_63

    return v16

    :cond_63
    return v17

    :cond_64
    if-lt v1, v4, :cond_14c

    const/high16 v0, 0x41600000    # 14.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_6d

    return v19

    :cond_6d
    cmpg-float v0, v2, v13

    if-gez v0, :cond_72

    return v18

    :cond_72
    cmpg-float v0, v2, v5

    if-gez v0, :cond_77

    return v16

    :cond_77
    return v17

    .line 957
    :cond_78
    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14c

    if-gt v1, v6, :cond_94

    cmpg-float v0, v2, v9

    if-gez v0, :cond_85

    return v19

    :cond_85
    const/high16 v0, 0x420c0000    # 35.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_8c

    return v18

    :cond_8c
    const/high16 v0, 0x42200000    # 40.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_93

    return v16

    :cond_93
    return v17

    :cond_94
    if-gt v1, v7, :cond_aa

    cmpg-float v0, v2, v15

    if-gez v0, :cond_9b

    return v19

    :cond_9b
    const/high16 v0, 0x42100000    # 36.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_a2

    return v18

    :cond_a2
    const/high16 v0, 0x42240000    # 41.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_a9

    return v16

    :cond_a9
    return v17

    :cond_aa
    if-lt v1, v4, :cond_14c

    cmpg-float v0, v2, v14

    if-gez v0, :cond_b1

    return v19

    :cond_b1
    const/high16 v0, 0x42140000    # 37.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_b8

    return v18

    :cond_b8
    const/high16 v0, 0x42280000    # 42.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_bf

    return v16

    :cond_bf
    return v17

    .line 991
    :cond_c0
    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_102

    if-gt v1, v6, :cond_dc

    const/high16 v0, 0x41000000    # 8.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_cf

    return v19

    :cond_cf
    const/high16 v0, 0x41a00000    # 20.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_d6

    return v18

    :cond_d6
    cmpg-float v0, v2, v13

    if-gez v0, :cond_db

    return v16

    :cond_db
    return v17

    :cond_dc
    if-gt v1, v7, :cond_ee

    cmpg-float v0, v2, v10

    if-gez v0, :cond_e3

    return v19

    :cond_e3
    cmpg-float v0, v2, v15

    if-gez v0, :cond_e8

    return v18

    :cond_e8
    cmpg-float v0, v2, v8

    if-gez v0, :cond_ed

    return v16

    :cond_ed
    return v17

    :cond_ee
    if-lt v1, v4, :cond_14c

    const/high16 v0, 0x41500000    # 13.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_f7

    return v19

    :cond_f7
    cmpg-float v0, v2, v13

    if-gez v0, :cond_fc

    return v18

    :cond_fc
    cmpg-float v0, v2, v5

    if-gez v0, :cond_101

    return v16

    :cond_101
    return v17

    .line 1023
    :cond_102
    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14c

    if-gt v1, v6, :cond_11e

    cmpg-float v0, v2, v9

    if-gez v0, :cond_10f

    return v19

    :cond_10f
    const/high16 v0, 0x42040000    # 33.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_116

    return v18

    :cond_116
    const/high16 v0, 0x421c0000    # 39.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_11d

    return v16

    :cond_11d
    return v17

    :cond_11e
    if-gt v1, v7, :cond_134

    cmpg-float v0, v2, v14

    if-gez v0, :cond_125

    return v19

    :cond_125
    const/high16 v0, 0x42080000    # 34.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_12c

    return v18

    :cond_12c
    const/high16 v0, 0x42200000    # 40.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_133

    return v16

    :cond_133
    return v17

    :cond_134
    if-lt v1, v4, :cond_14c

    const/high16 v0, 0x41c00000    # 24.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_13d

    return v19

    :cond_13d
    const/high16 v0, 0x42100000    # 36.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_144

    return v18

    :cond_144
    const/high16 v0, 0x42280000    # 42.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_14b

    return v16

    :cond_14b
    return v17

    :cond_14c
    return v19
.end method

.method public static getAxungeStandardRange(Ljava/lang/String;I)[F
    .registers 5

    const-string v0, "\u7537"

    .line 1063
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/16 v0, 0x3b

    const/16 v1, 0x27

    const/4 v2, 0x5

    if-eqz p0, :cond_23

    if-gt p1, v1, :cond_15

    new-array p0, v2, [F

    .line 1065
    fill-array-data p0, :array_3a

    goto :goto_38

    :cond_15
    if-gt p1, v0, :cond_1d

    new-array p0, v2, [F

    .line 1067
    fill-array-data p0, :array_48

    goto :goto_38

    :cond_1d
    new-array p0, v2, [F

    .line 1069
    fill-array-data p0, :array_56

    goto :goto_38

    :cond_23
    if-gt p1, v1, :cond_2b

    new-array p0, v2, [F

    .line 1073
    fill-array-data p0, :array_64

    goto :goto_38

    :cond_2b
    if-gt p1, v0, :cond_33

    new-array p0, v2, [F

    .line 1075
    fill-array-data p0, :array_72

    goto :goto_38

    :cond_33
    new-array p0, v2, [F

    .line 1077
    fill-array-data p0, :array_80

    :goto_38
    return-object p0

    nop

    :array_3a
    .array-data 4
        0x40a00000    # 5.0f
        0x41300000    # 11.0f
        0x41880000    # 17.0f
        0x41d80000    # 27.0f
        0x42340000    # 45.0f
    .end array-data

    :array_48
    .array-data 4
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41900000    # 18.0f
        0x41e00000    # 28.0f
        0x42340000    # 45.0f
    .end array-data

    :array_56
    .array-data 4
        0x40a00000    # 5.0f
        0x41600000    # 14.0f
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x42340000    # 45.0f
    .end array-data

    :array_64
    .array-data 4
        0x40a00000    # 5.0f
        0x41a80000    # 21.0f
        0x41e00000    # 28.0f
        0x42200000    # 40.0f
        0x42340000    # 45.0f
    .end array-data

    :array_72
    .array-data 4
        0x40a00000    # 5.0f
        0x41b00000    # 22.0f
        0x41e80000    # 29.0f
        0x42240000    # 41.0f
        0x42340000    # 45.0f
    .end array-data

    :array_80
    .array-data 4
        0x40a00000    # 5.0f
        0x41b80000    # 23.0f
        0x41f00000    # 30.0f
        0x42280000    # 42.0f
        0x42340000    # 45.0f
    .end array-data
.end method

.method public static getBmiCode(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)F
    .registers 8

    .line 904
    invoke-static {p1}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result p1

    if-eqz p1, :cond_1e

    const/high16 v0, 0x41600000    # 14.0f

    const/high16 v1, 0x41940000    # 18.5f

    const v2, 0x41bf3333    # 23.9f

    const/high16 v3, 0x41e00000    # 28.0f

    const/high16 v4, 0x42200000    # 40.0f

    .line 905
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v5

    invoke-static/range {v0 .. v5}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0

    :cond_1e
    const/high16 v0, 0x41600000    # 14.0f

    const/high16 v1, 0x41940000    # 18.5f

    const/high16 v2, 0x41c80000    # 25.0f

    const/high16 v3, 0x41f00000    # 30.0f

    const/high16 v4, 0x42200000    # 40.0f

    .line 907
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v5

    invoke-static/range {v0 .. v5}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0
.end method

.method public static getBmiInterval(Landroid/content/Context;)[F
    .registers 6

    const/4 v0, 0x5

    new-array v0, v0, [F

    .line 846
    invoke-static {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result p0

    if-eqz p0, :cond_13

    const p0, 0x41bf3333    # 23.9f

    const/high16 v1, 0x41e00000    # 28.0f

    goto :goto_17

    :cond_13
    const/high16 p0, 0x41c80000    # 25.0f

    const/high16 v1, 0x41f00000    # 30.0f

    :goto_17
    const/high16 v2, 0x42200000    # 40.0f

    const/4 v3, 0x0

    const/high16 v4, 0x41600000    # 14.0f

    aput v4, v0, v3

    const/4 v3, 0x1

    const/high16 v4, 0x41940000    # 18.5f

    aput v4, v0, v3

    const/4 v3, 0x2

    aput p0, v0, v3

    const/4 p0, 0x3

    aput v1, v0, p0

    const/4 p0, 0x4

    aput v2, v0, p0

    return-object v0
.end method

.method public static getBmiLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I
    .registers 4

    .line 884
    invoke-static {p1}, Lcom/chipsea/code/util/StandardUtil;->getBmiInterval(Landroid/content/Context;)[F

    move-result-object p1

    .line 885
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result p0

    const/4 v0, 0x1

    .line 886
    aget v1, p1, v0

    cmpg-float v1, p0, v1

    if-gez v1, :cond_10

    return v0

    :cond_10
    const/4 v0, 0x2

    .line 888
    aget v1, p1, v0

    cmpg-float v1, p0, v1

    if-gtz v1, :cond_18

    return v0

    :cond_18
    const/4 v0, 0x3

    .line 890
    aget p1, p1, v0

    cmpg-float p0, p0, p1

    if-gez p0, :cond_20

    return v0

    :cond_20
    const/4 p0, 0x4

    return p0
.end method

.method public static getBoneCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F
    .registers 6

    .line 1590
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result p1

    .line 1591
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v0

    .line 1592
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result p0

    const-string v1, "\u7537"

    .line 1593
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v2, 0x400a3d71    # 2.16f

    const v3, 0x3fd70a3e    # 1.6800001f

    if-eqz v1, :cond_43

    const/16 v0, 0x36

    if-gt p0, v0, :cond_27

    .line 1595
    invoke-static {v3, v2, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_27
    const/16 v0, 0x4b

    if-ge p0, v0, :cond_36

    const p0, 0x3ffae147    # 1.9599999f

    const v0, 0x402147ae    # 2.52f

    .line 1597
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_36
    if-lt p0, v0, :cond_70

    const p0, 0x400ae147    # 2.1699998f

    const v0, 0x40328f5b    # 2.7899997f

    .line 1599
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_43
    const-string v1, "\u5973"

    .line 1601
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_70

    const/16 v0, 0x27

    if-gt p0, v0, :cond_5a

    const p0, 0x3f9851ec    # 1.19f

    const v0, 0x3fc3d70a    # 1.53f

    .line 1603
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_5a
    const/16 v0, 0x3c

    if-gt p0, v0, :cond_69

    const p0, 0x3fbc28f5    # 1.4699999f

    const v0, 0x3ff1eb84    # 1.8899999f

    .line 1605
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_69
    if-le p0, v0, :cond_70

    .line 1607
    invoke-static {v3, v2, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_70
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method public static getBoneLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 11

    .line 1530
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result p1

    .line 1531
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v0

    .line 1532
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result p0

    const-string v1, "\u7537"

    .line 1533
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-wide v2, 0x40051eb860000000L    # 2.640000104904175

    const-wide v4, 0x400147ae20000000L    # 2.1600000858306885

    const/4 v6, 0x2

    const/4 v7, 0x3

    const/4 v8, 0x1

    if-eqz v1, :cond_67

    const/16 v0, 0x36

    if-gt p0, v0, :cond_35

    float-to-double p0, p1

    cmpg-double v0, p0, v4

    if-gtz v0, :cond_2f

    return v8

    :cond_2f
    cmpg-double v0, p0, v2

    if-gtz v0, :cond_34

    return v6

    :cond_34
    return v7

    :cond_35
    const/16 v0, 0x4b

    if-ge p0, v0, :cond_4f

    float-to-double p0, p1

    const-wide v0, 0x400428f5bccccccdL    # 2.519999957084656

    cmpg-double v2, p0, v0

    if-gez v2, :cond_44

    return v8

    :cond_44
    const-wide v0, 0x4008a3d703333334L    # 3.079999947547913

    cmpg-double v2, p0, v0

    if-gtz v2, :cond_4e

    return v6

    :cond_4e
    return v7

    :cond_4f
    if-lt p0, v0, :cond_b1

    float-to-double p0, p1

    const-wide v0, 0x400651eb7999999aL    # 2.7899999141693117

    cmpg-double v2, p0, v0

    if-gez v2, :cond_5c

    return v8

    :cond_5c
    const-wide v0, 0x400b47ae06666667L    # 3.4099998950958255

    cmpg-double v2, p0, v0

    if-gtz v2, :cond_66

    return v6

    :cond_66
    return v7

    :cond_67
    const-string v1, "\u5973"

    .line 1559
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b1

    const/16 v0, 0x27

    if-gt p0, v0, :cond_89

    float-to-double p0, p1

    const-wide v0, 0x3ff87ae153333333L    # 1.5300000429153442

    cmpg-double v2, p0, v0

    if-gez v2, :cond_7e

    return v8

    :cond_7e
    const-wide v0, 0x3ffdeb852ccccccdL    # 1.8700000524520874

    cmpg-double v2, p0, v0

    if-gtz v2, :cond_88

    return v6

    :cond_88
    return v7

    :cond_89
    const/16 v0, 0x3c

    if-gt p0, v0, :cond_a3

    float-to-double p0, p1

    const-wide v0, 0x3ffe3d708ccccccdL    # 1.8899999141693116

    cmpg-double v2, p0, v0

    if-gez v2, :cond_98

    return v8

    :cond_98
    const-wide v0, 0x40027ae13999999aL    # 2.3099998950958254

    cmpg-double v2, p0, v0

    if-gtz v2, :cond_a2

    return v6

    :cond_a2
    return v7

    :cond_a3
    if-le p0, v0, :cond_b1

    float-to-double p0, p1

    cmpg-double v0, p0, v4

    if-gez v0, :cond_ab

    return v8

    :cond_ab
    cmpg-double v0, p0, v2

    if-gtz v0, :cond_b0

    return v6

    :cond_b0
    return v7

    :cond_b1
    return v8
.end method

.method public static getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 3

    if-eqz p1, :cond_16

    .line 1098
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

    .line 1100
    :cond_16
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getCalHeight(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 3

    if-eqz p1, :cond_d

    .line 1341
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getHeight()I

    move-result v0

    if-lez v0, :cond_d

    .line 1342
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getHeight()I

    move-result p0

    return p0

    .line 1344
    :cond_d
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p0

    return p0
.end method

.method public static getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;
    .registers 4

    const-string v0, "\u7537"

    if-eqz p1, :cond_15

    .line 1084
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getHeight()I

    move-result v1

    if-lez v1, :cond_15

    .line 1085
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSex()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_12

    goto :goto_14

    :cond_12
    const-string v0, "\u5973"

    :goto_14
    return-object v0

    .line 1087
    :cond_15
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object v0, p0

    :goto_1d
    return-object v0
.end method

.method public static getCorpulentLevel(F)I
    .registers 4

    const/4 v0, 0x1

    const/high16 v1, 0x41200000    # 10.0f

    cmpg-float v2, p0, v1

    if-gtz v2, :cond_e

    const/high16 v2, -0x3ee00000    # -10.0f

    cmpl-float v2, p0, v2

    if-ltz v2, :cond_e

    return v0

    :cond_e
    const/high16 v2, 0x41a00000    # 20.0f

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_1a

    cmpg-float v1, p0, v2

    if-gtz v1, :cond_1a

    const/4 p0, 0x2

    return p0

    :cond_1a
    const/high16 v1, 0x41f00000    # 30.0f

    cmpl-float v2, p0, v2

    if-ltz v2, :cond_26

    cmpg-float v2, p0, v1

    if-gtz v2, :cond_26

    const/4 p0, 0x3

    return p0

    :cond_26
    const/high16 v2, 0x42480000    # 50.0f

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_32

    cmpg-float v1, p0, v2

    if-gtz v1, :cond_32

    const/4 p0, 0x4

    return p0

    :cond_32
    cmpl-float p0, p0, v2

    if-lez p0, :cond_38

    const/4 p0, 0x5

    return p0

    :cond_38
    return v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/StandardUtil;
    .registers 3

    .line 130
    sget-object v0, Lcom/chipsea/code/util/StandardUtil;->instance:Lcom/chipsea/code/util/StandardUtil;

    if-nez v0, :cond_17

    .line 131
    const-class v0, Lcom/chipsea/code/util/StandardUtil;

    monitor-enter v0

    .line 132
    :try_start_7
    sget-object v1, Lcom/chipsea/code/util/StandardUtil;->instance:Lcom/chipsea/code/util/StandardUtil;

    if-nez v1, :cond_12

    .line 133
    new-instance v1, Lcom/chipsea/code/util/StandardUtil;

    invoke-direct {v1, p0}, Lcom/chipsea/code/util/StandardUtil;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/chipsea/code/util/StandardUtil;->instance:Lcom/chipsea/code/util/StandardUtil;

    .line 135
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw p0

    .line 137
    :cond_17
    :goto_17
    sget-object p0, Lcom/chipsea/code/util/StandardUtil;->instance:Lcom/chipsea/code/util/StandardUtil;

    return-object p0
.end method

.method public static getMetabolismCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F
    .registers 14

    .line 1477
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result p1

    .line 1478
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result v0

    .line 1479
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u7537"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/16 v1, 0x45

    const/16 v2, 0x31

    const/16 v3, 0x1d

    const/16 v4, 0x11

    const/16 v5, 0xe

    const/16 v6, 0xb

    const/16 v7, 0x8

    const v8, 0x44264000    # 665.0f

    const/high16 v9, 0x440c0000    # 560.0f

    const/4 v10, 0x5

    const/4 v11, 0x2

    if-eqz p0, :cond_9e

    if-gt v0, v11, :cond_34

    .line 1481
    invoke-static {v9, v8, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_34
    if-gt v0, v10, :cond_40

    const/high16 p0, 0x44340000    # 720.0f

    const v0, 0x4455c000    # 855.0f

    .line 1483
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_40
    if-gt v0, v7, :cond_4c

    const/high16 p0, 0x445a0000    # 872.0f

    const v0, 0x44817000    # 1035.5f

    .line 1485
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_4c
    if-ge v0, v6, :cond_58

    const/high16 p0, 0x44810000    # 1032.0f

    const v0, 0x44993000    # 1225.5f

    .line 1487
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_58
    if-ge v0, v5, :cond_64

    const/high16 p0, 0x44940000    # 1184.0f

    const v0, 0x44afc000    # 1406.0f

    .line 1489
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_64
    if-ge v0, v4, :cond_70

    const/high16 p0, 0x44a10000    # 1288.0f

    const v0, 0x44bf3000    # 1529.5f

    .line 1491
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_70
    if-ge v0, v3, :cond_7c

    const/high16 p0, 0x449b0000    # 1240.0f

    const v0, 0x44b81000    # 1472.5f

    .line 1493
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_7c
    if-ge v0, v2, :cond_88

    const/high16 p0, 0x44960000    # 1200.0f

    const v0, 0x44b22000    # 1425.0f

    .line 1495
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_88
    if-ge v0, v1, :cond_94

    const/high16 p0, 0x44870000    # 1080.0f

    const v0, 0x44a05000    # 1282.5f

    .line 1497
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_94
    const/high16 p0, 0x44740000    # 976.0f

    const v0, 0x4490e000    # 1159.0f

    .line 1499
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_9e
    if-gt v0, v11, :cond_a5

    .line 1503
    invoke-static {v9, v8, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_a5
    if-gt v0, v10, :cond_b1

    const/high16 p0, 0x442c0000    # 688.0f

    const v0, 0x444c4000    # 817.0f

    .line 1505
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_b1
    if-gt v0, v7, :cond_bd

    const/high16 p0, 0x44480000    # 800.0f

    const v0, 0x446d8000    # 950.0f

    .line 1507
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_bd
    if-ge v0, v6, :cond_c9

    const/high16 p0, 0x446c0000    # 944.0f

    const v0, 0x448c2000    # 1121.0f

    .line 1509
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_c9
    if-ge v0, v5, :cond_d5

    const/high16 p0, 0x44860000    # 1072.0f

    const v0, 0x449f2000    # 1273.0f

    .line 1511
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_d5
    if-ge v0, v4, :cond_e1

    const/high16 p0, 0x44820000    # 1040.0f

    const v0, 0x449a6000    # 1235.0f

    .line 1513
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_e1
    if-ge v0, v3, :cond_ed

    const/high16 p0, 0x44720000    # 968.0f

    const v0, 0x448fb000    # 1149.5f

    .line 1515
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_ed
    if-ge v0, v2, :cond_f9

    const/high16 p0, 0x446a0000    # 936.0f

    const v0, 0x448af000    # 1111.5f

    .line 1517
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_f9
    if-ge v0, v1, :cond_105

    const/high16 p0, 0x445e0000    # 888.0f

    const v0, 0x4483d000    # 1054.5f

    .line 1519
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_105
    const/high16 p0, 0x444a0000    # 808.0f

    const v0, 0x446fe000    # 959.5f

    .line 1521
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0
.end method

.method private static getMetabolismLevel(FI)I
    .registers 4

    int-to-float p1, p1

    const v0, 0x3f733333    # 0.95f

    mul-float v0, v0, p1

    cmpg-float v1, p0, v0

    if-gez v1, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    cmpl-float v0, p0, v0

    if-ltz v0, :cond_1b

    const v0, 0x3f866666    # 1.05f

    mul-float p1, p1, v0

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_1b

    const/4 p0, 0x2

    return p0

    :cond_1b
    const/4 p0, 0x3

    return p0
.end method

.method public static getMetabolismLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 13

    .line 1410
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result p1

    .line 1411
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result v0

    .line 1412
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u7537"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/16 v1, 0x45

    const/16 v2, 0x31

    const/16 v3, 0x1d

    const/16 v4, 0x11

    const/16 v5, 0xe

    const/16 v6, 0xb

    const/16 v7, 0x8

    const/16 v8, 0x2bc

    const/4 v9, 0x5

    const/4 v10, 0x2

    if-eqz p0, :cond_80

    if-gt v0, v10, :cond_31

    .line 1414
    invoke-static {p1, v8}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_31
    if-gt v0, v9, :cond_3a

    const/16 p0, 0x384

    .line 1416
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_3a
    if-gt v0, v7, :cond_43

    const/16 p0, 0x442

    .line 1418
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_43
    if-gt v0, v6, :cond_4c

    const/16 p0, 0x50a

    .line 1420
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_4c
    if-gt v0, v5, :cond_55

    const/16 p0, 0x5c8

    .line 1422
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_55
    if-gt v0, v4, :cond_5e

    const/16 p0, 0x64a

    .line 1424
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_5e
    if-gt v0, v3, :cond_67

    const/16 p0, 0x60e

    .line 1426
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_67
    if-gt v0, v2, :cond_70

    const/16 p0, 0x5dc

    .line 1428
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_70
    if-gt v0, v1, :cond_79

    const/16 p0, 0x546

    .line 1430
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_79
    const/16 p0, 0x4c4

    .line 1432
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_80
    if-gt v0, v10, :cond_87

    .line 1436
    invoke-static {p1, v8}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_87
    if-gt v0, v9, :cond_90

    const/16 p0, 0x35c

    .line 1438
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_90
    if-gt v0, v7, :cond_99

    const/16 p0, 0x3e8

    .line 1440
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_99
    if-gt v0, v6, :cond_a2

    const/16 p0, 0x49c

    .line 1442
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_a2
    if-gt v0, v5, :cond_ab

    const/16 p0, 0x53c

    .line 1444
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_ab
    if-gt v0, v4, :cond_b4

    const/16 p0, 0x514

    .line 1446
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_b4
    if-gt v0, v3, :cond_bd

    const/16 p0, 0x4ba

    .line 1448
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_bd
    if-gt v0, v2, :cond_c6

    const/16 p0, 0x492

    .line 1450
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_c6
    if-gt v0, v1, :cond_cf

    const/16 p0, 0x456

    .line 1452
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0

    :cond_cf
    const/16 p0, 0x3f2

    .line 1454
    invoke-static {p1, p0}, Lcom/chipsea/code/util/StandardUtil;->getMetabolismLevel(FI)I

    move-result p0

    return p0
.end method

.method public static getMuscleCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F
    .registers 3

    .line 1374
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result p1

    .line 1375
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u7537"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    const/high16 p0, 0x41d00000    # 26.0f

    const/high16 v0, 0x41f80000    # 31.0f

    .line 1376
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0

    :cond_19
    const/high16 p0, 0x41a80000    # 21.0f

    const/high16 v0, 0x41c80000    # 25.0f

    .line 1378
    invoke-static {p0, v0, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode2(FFF)F

    move-result p0

    return p0
.end method

.method public static getMuscleLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I
    .registers 10

    .line 1249
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v0

    .line 1250
    invoke-static {p0, p1}, Lcom/chipsea/code/util/StandardUtil;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v1

    .line 1251
    invoke-static {p0, p1}, Lcom/chipsea/code/util/StandardUtil;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p0

    .line 1252
    invoke-static {p2}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result p1

    const-string p2, "\u7537"

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x3

    if-eqz p1, :cond_3f

    .line 1253
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    const/high16 p0, 0x41f80000    # 31.0f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_28

    return v3

    :cond_28
    const/high16 p0, 0x42180000    # 38.0f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_2f

    return v2

    :cond_2f
    return v4

    :cond_30
    const/high16 p0, 0x41c80000    # 25.0f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_37

    return v3

    :cond_37
    const/high16 p0, 0x41e80000    # 29.0f

    cmpg-float p0, v0, p0

    if-gtz p0, :cond_3e

    return v2

    :cond_3e
    return v4

    .line 1272
    :cond_3f
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/16 p2, 0x3b

    const/16 v1, 0x27

    if-eqz p1, :cond_a9

    if-gt p0, v1, :cond_6a

    float-to-double p0, v0

    const-wide v0, 0x4040a66666666666L    # 33.3

    cmpg-double p2, p0, v0

    if-gez p2, :cond_56

    return v3

    :cond_56
    const-wide v0, 0x4043b33333333333L    # 39.4

    cmpg-double p2, p0, v0

    if-gez p2, :cond_60

    return v2

    :cond_60
    const-wide v0, 0x40460ccccccccccdL    # 44.1

    cmpg-double p2, p0, v0

    if-gez p2, :cond_69

    :cond_69
    return v4

    :cond_6a
    if-le p0, v1, :cond_8d

    if-gt p0, p2, :cond_8d

    float-to-double p0, v0

    const-wide v0, 0x40408ccccccccccdL    # 33.1

    cmpg-double p2, p0, v0

    if-gez p2, :cond_79

    return v3

    :cond_79
    const-wide v0, 0x404399999999999aL    # 39.2

    cmpg-double p2, p0, v0

    if-gez p2, :cond_83

    return v2

    :cond_83
    const-wide v0, 0x4045f33333333333L    # 43.9

    cmpg-double p2, p0, v0

    if-gez p2, :cond_8c

    :cond_8c
    return v4

    :cond_8d
    float-to-double p0, v0

    const-wide v5, 0x4040733333333333L    # 32.9

    cmpg-double p2, p0, v5

    if-gez p2, :cond_98

    return v3

    :cond_98
    const/high16 p2, 0x421c0000    # 39.0f

    cmpg-float p2, v0, p2

    if-gez p2, :cond_9f

    return v2

    :cond_9f
    const-wide v0, 0x4045d9999999999aL    # 43.7

    cmpg-double p2, p0, v0

    if-gez p2, :cond_a8

    :cond_a8
    return v4

    :cond_a9
    if-gt p0, v1, :cond_c3

    const p0, 0x41c26666    # 24.3f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_b3

    return v3

    :cond_b3
    const p0, 0x41f33333    # 30.4f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_bb

    return v2

    :cond_bb
    const p0, 0x420d999a    # 35.4f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_c2

    :cond_c2
    return v4

    :cond_c3
    if-le p0, v1, :cond_df

    if-gt p0, p2, :cond_df

    const p0, 0x41c0cccd    # 24.1f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_cf

    return v3

    :cond_cf
    const p0, 0x41f1999a    # 30.2f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_d7

    return v2

    :cond_d7
    const p0, 0x420ccccd    # 35.2f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_de

    :cond_de
    return v4

    :cond_df
    const p0, 0x41bf3333    # 23.9f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_e7

    return v3

    :cond_e7
    const/high16 p0, 0x41f00000    # 30.0f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_ee

    return v2

    :cond_ee
    const/high16 p0, 0x420c0000    # 35.0f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_f4

    :cond_f4
    return v4
.end method

.method public static getNewMuscleStandardRange(Ljava/lang/String;I)[F
    .registers 4

    const-string v0, "\u7537"

    .line 1350
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/16 v0, 0xa0

    const/4 v1, 0x4

    if-eqz p0, :cond_25

    if-ge p1, v0, :cond_13

    new-array p0, v1, [F

    .line 1352
    fill-array-data p0, :array_40

    goto :goto_3e

    :cond_13
    if-lt p1, v0, :cond_1f

    const/16 p0, 0xaa

    if-gt p1, p0, :cond_1f

    new-array p0, v1, [F

    .line 1354
    fill-array-data p0, :array_4c

    goto :goto_3e

    :cond_1f
    new-array p0, v1, [F

    .line 1356
    fill-array-data p0, :array_58

    goto :goto_3e

    :cond_25
    const/16 p0, 0x96

    if-ge p1, p0, :cond_2f

    new-array p0, v1, [F

    .line 1360
    fill-array-data p0, :array_64

    goto :goto_3e

    :cond_2f
    if-lt p1, p0, :cond_39

    if-gt p1, v0, :cond_39

    new-array p0, v1, [F

    .line 1362
    fill-array-data p0, :array_70

    goto :goto_3e

    :cond_39
    new-array p0, v1, [F

    .line 1364
    fill-array-data p0, :array_7c

    :goto_3e
    return-object p0

    nop

    :array_40
    .array-data 4
        0x41f00000    # 30.0f
        0x421a0000    # 38.5f
        0x423a0000    # 46.5f
        0x42580000    # 54.0f
    .end array-data

    :array_4c
    .array-data 4
        0x42100000    # 36.0f
        0x42300000    # 44.0f
        0x4251999a    # 52.4f
        0x42700000    # 60.0f
    .end array-data

    :array_58
    .array-data 4
        0x421c0000    # 39.0f
        0x4245999a    # 49.4f
        0x426d999a    # 59.4f
        0x428a0000    # 69.0f
    .end array-data

    :array_64
    .array-data 4
        0x41200000    # 10.0f
        0x41af3333    # 21.9f
        0x420acccd    # 34.7f
        0x423c0000    # 47.0f
    .end array-data

    :array_70
    .array-data 4
        0x41d80000    # 27.0f
        0x4203999a    # 32.9f
        0x42160000    # 37.5f
        0x42280000    # 42.0f
    .end array-data

    :array_7c
    .array-data 4
        0x41f00000    # 30.0f
        0x42120000    # 36.5f
        0x422a0000    # 42.5f
        0x42400000    # 48.0f
    .end array-data
.end method

.method public static getProteinLevel(F)I
    .registers 3

    const/high16 v0, 0x41800000    # 16.0f

    cmpg-float v1, p0, v0

    if-gez v1, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    cmpl-float v0, p0, v0

    if-ltz v0, :cond_14

    const/high16 v0, 0x41a00000    # 20.0f

    cmpg-float p0, p0, v0

    if-gtz p0, :cond_14

    const/4 p0, 0x2

    return p0

    :cond_14
    const/4 p0, 0x3

    return p0
.end method

.method private static getStandardCode2(FFF)F
    .registers 7

    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v1, 0x40a00000    # 5.0f

    cmpg-float v2, p2, p0

    if-gtz v2, :cond_9

    goto :goto_19

    :cond_9
    cmpg-float v2, p2, p1

    if-gez v2, :cond_17

    const/high16 v2, 0x40800000    # 4.0f

    sub-float v3, p2, p0

    mul-float v3, v3, v2

    sub-float/2addr p1, p0

    div-float/2addr v3, p1

    add-float/2addr v0, v3

    goto :goto_19

    :cond_17
    const/high16 v0, 0x40a00000    # 5.0f

    :goto_19
    const/4 p0, 0x0

    cmpl-float p0, p2, p0

    if-nez p0, :cond_20

    const/high16 v0, 0x40a00000    # 5.0f

    :cond_20
    div-float/2addr v0, v1

    const/high16 p0, 0x41200000    # 10.0f

    mul-float v0, v0, p0

    return v0
.end method

.method private static getStandardCode3(FFFFF)F
    .registers 9

    const/high16 v0, 0x40a00000    # 5.0f

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, p4, p0

    if-lez v2, :cond_2d

    cmpl-float v2, p4, p3

    if-lez v2, :cond_d

    goto :goto_2d

    :cond_d
    const/high16 v2, 0x40800000    # 4.0f

    cmpg-float v3, p4, p1

    if-gtz v3, :cond_1b

    sub-float p2, p4, p0

    mul-float p2, p2, v2

    sub-float/2addr p1, p0

    div-float/2addr p2, p1

    add-float/2addr v1, p2

    goto :goto_2d

    :cond_1b
    cmpg-float p0, p4, p2

    if-gtz p0, :cond_22

    const/high16 v1, 0x40a00000    # 5.0f

    goto :goto_2d

    :cond_22
    cmpg-float p0, p4, p3

    if-gtz p0, :cond_2d

    sub-float p0, p3, p4

    mul-float p0, p0, v2

    sub-float/2addr p3, p2

    div-float/2addr p0, p3

    add-float/2addr v1, p0

    :cond_2d
    :goto_2d
    const/4 p0, 0x0

    cmpl-float p0, p4, p0

    if-nez p0, :cond_34

    const/high16 v1, 0x40a00000    # 5.0f

    :cond_34
    div-float/2addr v1, v0

    const/high16 p0, 0x41200000    # 10.0f

    mul-float v1, v1, p0

    return v1
.end method

.method private static getStandardCode4(FFFFFF)F
    .registers 7

    add-float/2addr p2, p1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p2, p1

    const/high16 p1, 0x3f800000    # 1.0f

    cmpg-float p3, p5, p0

    if-lez p3, :cond_28

    cmpl-float p3, p5, p4

    if-lez p3, :cond_f

    goto :goto_28

    :cond_f
    const/high16 p3, 0x40800000    # 4.0f

    cmpg-float v0, p5, p2

    if-gtz v0, :cond_1d

    sub-float p4, p5, p0

    mul-float p4, p4, p3

    sub-float/2addr p2, p0

    div-float/2addr p4, p2

    add-float/2addr p1, p4

    goto :goto_28

    :cond_1d
    cmpg-float p0, p5, p4

    if-gtz p0, :cond_28

    sub-float p0, p4, p5

    mul-float p0, p0, p3

    sub-float/2addr p4, p2

    div-float/2addr p0, p4

    add-float/2addr p1, p0

    :cond_28
    :goto_28
    const/4 p0, 0x0

    const/high16 p2, 0x40a00000    # 5.0f

    cmpl-float p0, p5, p0

    if-nez p0, :cond_31

    const/high16 p1, 0x40a00000    # 5.0f

    :cond_31
    div-float/2addr p1, p2

    const/high16 p0, 0x41200000    # 10.0f

    mul-float p1, p1, p0

    return p1
.end method

.method public static getThinLevel(FLcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 5

    .line 1681
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleDataInfo;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x42c80000    # 100.0f

    div-float/2addr p1, p2

    const/high16 p2, 0x41900000    # 18.0f

    mul-float p2, p2, p1

    mul-float p2, p2, p1

    const/4 v0, 0x1

    cmpg-float v1, p0, p2

    if-gtz v1, :cond_14

    return v0

    :cond_14
    const/high16 v1, 0x41a00000    # 20.0f

    cmpl-float p2, p0, p2

    if-ltz p2, :cond_24

    mul-float p2, p1, v1

    mul-float p2, p2, p1

    cmpg-float p2, p0, p2

    if-gtz p2, :cond_24

    const/4 p0, 0x2

    return p0

    :cond_24
    mul-float v1, v1, p1

    mul-float v1, v1, p1

    const/high16 p2, 0x41b80000    # 23.0f

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_38

    mul-float v1, p1, p2

    mul-float v1, v1, p1

    cmpg-float v1, p0, v1

    if-gtz v1, :cond_38

    const/4 p0, 0x3

    return p0

    :cond_38
    mul-float p2, p2, p1

    mul-float p2, p2, p1

    cmpl-float p0, p0, p2

    if-ltz p0, :cond_42

    const/4 p0, 0x4

    return p0

    :cond_42
    return v0
.end method

.method public static getVisceraCode(Lcom/chipsea/mode/RoleDataInfo;)F
    .registers 7

    .line 1402
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v5

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x41100000    # 9.0f

    const/high16 v3, 0x41600000    # 14.0f

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static/range {v0 .. v5}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode4(FFFFFF)F

    move-result p0

    return p0
.end method

.method public static getVisceraLevel(Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 2

    .line 1386
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/high16 v0, 0x41100000    # 9.0f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_14

    const/4 p0, 0x2

    return p0

    :cond_14
    const/high16 v0, 0x41600000    # 14.0f

    cmpg-float p0, p0, v0

    if-gtz p0, :cond_1c

    const/4 p0, 0x3

    return p0

    :cond_1c
    const/4 p0, 0x4

    return p0
.end method

.method public static getWaterCode(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)F
    .registers 6

    .line 1225
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result v0

    .line 1226
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u7537"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/16 v1, 0x1e

    const/high16 v2, 0x42840000    # 66.0f

    const v3, 0x42173333    # 37.8f

    if-eqz p0, :cond_3a

    if-gt v0, v1, :cond_2b

    const p0, 0x42566666    # 53.6f

    const/high16 v0, 0x42640000    # 57.0f

    .line 1229
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p1

    .line 1228
    invoke-static {v3, p0, v0, v2, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode3(FFFFF)F

    move-result p0

    return p0

    :cond_2b
    const p0, 0x42513333    # 52.3f

    const v0, 0x425e6666    # 55.6f

    .line 1232
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p1

    .line 1231
    invoke-static {v3, p0, v0, v2, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode3(FFFFF)F

    move-result p0

    return p0

    :cond_3a
    if-gt v0, v1, :cond_4a

    const/high16 p0, 0x42460000    # 49.5f

    const v0, 0x4253999a    # 52.9f

    .line 1237
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p1

    .line 1236
    invoke-static {v3, p0, v0, v2, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode3(FFFFF)F

    move-result p0

    return p0

    :cond_4a
    const p0, 0x42406666    # 48.1f

    const/high16 v0, 0x424e0000    # 51.5f

    .line 1240
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p1

    .line 1239
    invoke-static {v3, p0, v0, v2, p1}, Lcom/chipsea/code/util/StandardUtil;->getStandardCode3(FFFFF)F

    move-result p0

    return p0
.end method

.method public static getWaterLevel(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I
    .registers 9

    .line 1156
    invoke-static {p0, p1}, Lcom/chipsea/code/util/StandardUtil;->getCalSex(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)Ljava/lang/String;

    move-result-object v0

    .line 1157
    invoke-static {p0, p1}, Lcom/chipsea/code/util/StandardUtil;->getCalAge(Lcom/chipsea/mode/RoleInfo;Lcom/chipsea/mode/RoleDataInfo;)I

    move-result p0

    const-string v1, "\u7537"

    .line 1160
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x1e

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-eqz v0, :cond_55

    if-gt p0, v1, :cond_36

    .line 1162
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p0

    float-to-double v0, p0

    const-wide v5, 0x404acccccccccccdL    # 53.6

    cmpg-double p0, v0, v5

    if-gez p0, :cond_26

    return v4

    .line 1164
    :cond_26
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p0

    float-to-double p0, p0

    const-wide v0, 0x404c800000000000L    # 57.0

    cmpg-double v4, p0, v0

    if-gtz v4, :cond_35

    return v2

    :cond_35
    return v3

    .line 1171
    :cond_36
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p0

    float-to-double v0, p0

    const-wide v5, 0x404a266666666666L    # 52.3

    cmpg-double p0, v0, v5

    if-gtz p0, :cond_45

    return v4

    .line 1173
    :cond_45
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p0

    float-to-double p0, p0

    const-wide v0, 0x404bcccccccccccdL    # 55.6

    cmpg-double v4, p0, v0

    if-gtz v4, :cond_54

    return v2

    :cond_54
    return v3

    :cond_55
    if-gt p0, v1, :cond_76

    .line 1181
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p0

    float-to-double v0, p0

    const-wide v5, 0x4048c00000000000L    # 49.5

    cmpg-double p0, v0, v5

    if-gez p0, :cond_66

    return v4

    .line 1183
    :cond_66
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p0

    float-to-double p0, p0

    const-wide v0, 0x404a733333333333L    # 52.9

    cmpg-double v4, p0, v0

    if-gtz v4, :cond_75

    return v2

    :cond_75
    return v3

    .line 1189
    :cond_76
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p0

    float-to-double v0, p0

    const-wide v5, 0x40480ccccccccccdL    # 48.1

    cmpg-double p0, v0, v5

    if-gez p0, :cond_85

    return v4

    .line 1191
    :cond_85
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result p0

    float-to-double p0, p0

    const-wide v0, 0x4049c00000000000L    # 51.5

    cmpg-double v4, p0, v0

    if-gtz v4, :cond_94

    return v2

    :cond_94
    return v3
.end method

.method public static getWaterStandardRange(Ljava/lang/String;I)[F
    .registers 4

    const-string v0, "\u7537"

    .line 1204
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/16 v0, 0x1e

    const/4 v1, 0x4

    if-eqz p0, :cond_19

    if-gt p1, v0, :cond_13

    new-array p0, v1, [F

    .line 1206
    fill-array-data p0, :array_28

    goto :goto_26

    :cond_13
    new-array p0, v1, [F

    .line 1208
    fill-array-data p0, :array_34

    goto :goto_26

    :cond_19
    if-gt p1, v0, :cond_21

    new-array p0, v1, [F

    .line 1212
    fill-array-data p0, :array_40

    goto :goto_26

    :cond_21
    new-array p0, v1, [F

    .line 1214
    fill-array-data p0, :array_4c

    :goto_26
    return-object p0

    nop

    :array_28
    .array-data 4
        0x42173333    # 37.8f
        0x42566666    # 53.6f
        0x42640000    # 57.0f
        0x42840000    # 66.0f
    .end array-data

    :array_34
    .array-data 4
        0x42173333    # 37.8f
        0x42513333    # 52.3f
        0x425e6666    # 55.6f
        0x42840000    # 66.0f
    .end array-data

    :array_40
    .array-data 4
        0x42173333    # 37.8f
        0x42460000    # 49.5f
        0x4253999a    # 52.9f
        0x42840000    # 66.0f
    .end array-data

    :array_4c
    .array-data 4
        0x42173333    # 37.8f
        0x42406666    # 48.1f
        0x424e0000    # 51.5f
        0x42840000    # 66.0f
    .end array-data
.end method

.method public static getWeightExchangeValue1(Landroid/content/Context;FLjava/lang/String;B)Ljava/lang/String;
    .registers 7

    .line 268
    invoke-static {p3}, Lcom/chipsea/btlib/util/BytesUtil;->getDigit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    move-result-object v0

    .line 269
    invoke-static {p3}, Lcom/chipsea/btlib/util/BytesUtil;->getUnit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    move-result-object p3

    .line 270
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->KG:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    .line 273
    invoke-static {p0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result p0

    const/16 v2, 0x57a

    if-ne p0, v2, :cond_1d

    .line 276
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->JIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    .line 277
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2JIN(F)F

    move-result p0

    goto :goto_2f

    :cond_1d
    const/16 v2, 0x579

    if-ne p0, v2, :cond_28

    .line 279
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->LB:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    .line 280
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2LB(F)F

    move-result p0

    goto :goto_2f

    :cond_28
    const/16 v2, 0x57b

    if-ne p0, v2, :cond_2e

    .line 282
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->ST:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    :cond_2e
    move p0, p1

    :goto_2f
    const/4 v2, 0x1

    if-ne v1, p3, :cond_3b

    if-eqz p2, :cond_3b

    .line 288
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-lez p3, :cond_3b

    const/4 v2, 0x0

    :cond_3b
    if-eqz v2, :cond_86

    .line 296
    new-instance p2, Ljava/text/DecimalFormatSymbols;

    invoke-direct {p2}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 p3, 0x2e

    .line 297
    invoke-virtual {p2, p3}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 299
    sget-object p3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->ST:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    if-ne v1, p3, :cond_50

    .line 300
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2ST(F)Ljava/lang/String;

    move-result-object p2

    goto :goto_86

    .line 302
    :cond_50
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ZERO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    if-ne v0, p1, :cond_69

    .line 303
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    float-to-int p0, p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_86

    .line 304
    :cond_69
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ONE:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    if-ne v0, p1, :cond_7a

    .line 307
    new-instance p1, Ljava/text/DecimalFormat;

    const-string p3, "#0.0"

    invoke-direct {p1, p3, p2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    float-to-double p2, p0

    .line 308
    invoke-virtual {p1, p2, p3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p2

    goto :goto_86

    .line 312
    :cond_7a
    new-instance p1, Ljava/text/DecimalFormat;

    const-string p3, "#0.00"

    invoke-direct {p1, p3, p2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    float-to-double p2, p0

    .line 313
    invoke-virtual {p1, p2, p3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p2

    :cond_86
    :goto_86
    return-object p2
.end method

.method public static getWeightFromBmi(FF)F
    .registers 3

    mul-float p0, p0, p0

    const v0, 0x461c4000    # 10000.0f

    div-float/2addr p0, v0

    mul-float p0, p0, p1

    return p0
.end method

.method public static getWeightInterval(Landroid/content/Context;Lcom/chipsea/mode/RoleInfo;)[F
    .registers 7

    const/4 v0, 0x5

    new-array v0, v0, [F

    .line 812
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2}, Lcom/chipsea/code/util/StandardUtil;->getWeightFromBmi(FF)F

    move-result v1

    .line 814
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41940000    # 18.5f

    invoke-static {v2, v3}, Lcom/chipsea/code/util/StandardUtil;->getWeightFromBmi(FF)F

    move-result v2

    .line 818
    invoke-static {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 819
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p0

    int-to-float p0, p0

    const v3, 0x41bf3333    # 23.9f

    invoke-static {p0, v3}, Lcom/chipsea/code/util/StandardUtil;->getWeightFromBmi(FF)F

    move-result p0

    .line 821
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-static {v3, v4}, Lcom/chipsea/code/util/StandardUtil;->getWeightFromBmi(FF)F

    move-result v3

    goto :goto_51

    .line 824
    :cond_3b
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p0

    int-to-float p0, p0

    const/high16 v3, 0x41c80000    # 25.0f

    invoke-static {p0, v3}, Lcom/chipsea/code/util/StandardUtil;->getWeightFromBmi(FF)F

    move-result p0

    .line 826
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v3, v4}, Lcom/chipsea/code/util/StandardUtil;->getWeightFromBmi(FF)F

    move-result v3

    .line 829
    :goto_51
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {p1, v4}, Lcom/chipsea/code/util/StandardUtil;->getWeightFromBmi(FF)F

    move-result p1

    const/4 v4, 0x0

    aput v1, v0, v4

    const/4 v1, 0x1

    aput v2, v0, v1

    const/4 v1, 0x2

    aput p0, v0, v1

    const/4 p0, 0x3

    aput v3, v0, p0

    const/4 p0, 0x4

    aput p1, v0, p0

    return-object v0
.end method

.method public static getWeightLevel(Lcom/chipsea/mode/RoleDataInfo;Landroid/content/Context;)I
    .registers 4

    .line 866
    invoke-static {p1}, Lcom/chipsea/code/engine/DataEngine;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/engine/DataEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/engine/DataEngine;->getCurRole()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 867
    invoke-static {p1, v0}, Lcom/chipsea/code/util/StandardUtil;->getWeightInterval(Landroid/content/Context;Lcom/chipsea/mode/RoleInfo;)[F

    move-result-object p1

    .line 868
    invoke-virtual {p0}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result p0

    const/4 v0, 0x1

    .line 869
    aget v1, p1, v0

    cmpg-float v1, p0, v1

    if-gez v1, :cond_18

    return v0

    :cond_18
    const/4 v0, 0x2

    .line 871
    aget v1, p1, v0

    cmpg-float v1, p0, v1

    if-gtz v1, :cond_20

    return v0

    :cond_20
    const/4 v0, 0x3

    .line 873
    aget p1, p1, v0

    cmpg-float p0, p0, p1

    if-gez p0, :cond_28

    return v0

    :cond_28
    const/4 p0, 0x4

    return p0
.end method

.method private static isChinese(C)Z
    .registers 2

    .line 50
    invoke-static {p0}, Ljava/lang/Character$UnicodeBlock;->of(C)Ljava/lang/Character$UnicodeBlock;

    move-result-object p0

    .line 51
    sget-object v0, Ljava/lang/Character$UnicodeBlock;->CJK_UNIFIED_IDEOGRAPHS:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1f

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->CJK_COMPATIBILITY_IDEOGRAPHS:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1f

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->CJK_UNIFIED_IDEOGRAPHS_EXTENSION_A:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1f

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->GENERAL_PUNCTUATION:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1f

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->CJK_SYMBOLS_AND_PUNCTUATION:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1f

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->HALFWIDTH_AND_FULLWIDTH_FORMS:Ljava/lang/Character$UnicodeBlock;

    if-ne p0, v0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method

.method public static isEmail(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "[A-Z0-9a-z._%+-]+@[A-Z0-9a-z._-]+\\.[A-Za-z]{2,4}"

    .line 121
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 122
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 123
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0
.end method

.method public static isMobileNO(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "^1\\d{10}$"

    .line 108
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 109
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 110
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0
.end method

.method public static isNameOk(Ljava/lang/String;)Z
    .registers 1

    const/4 p0, 0x1

    return p0
.end method

.method public static isTextLengthLimitOver(Ljava/lang/String;I)Z
    .registers 6

    .line 85
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 87
    :goto_7
    array-length v3, p0

    if-ge v1, v3, :cond_1a

    .line 88
    aget-char v3, p0, v1

    invoke-static {v3}, Lcom/chipsea/code/util/StandardUtil;->isChinese(C)Z

    move-result v3

    if-eqz v3, :cond_15

    add-int/lit8 v2, v2, 0x2

    goto :goto_17

    :cond_15
    add-int/lit8 v2, v2, 0x1

    :goto_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_1a
    if-le v2, p1, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    return v0
.end method

.method public static md5(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    :try_start_0
    const-string v0, "MD5"

    .line 150
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const-string v1, "UTF-8"

    .line 151
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 150
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0
    :try_end_10
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_10} :catch_41
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_10} :catch_38

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 158
    array-length v1, p0

    const/4 v2, 0x0

    :goto_1a
    if-ge v2, v1, :cond_33

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x10

    if-ge v3, v4, :cond_29

    const-string v4, "0"

    .line 160
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    :cond_29
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 163
    :cond_33
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_38
    move-exception p0

    .line 155
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Huh, UTF-8 should be supported?"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_41
    move-exception p0

    .line 153
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Huh, MD5 should be supported?"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public ExchangeUnitCmToFeetAndInch(F)[I
    .registers 6

    const/4 v0, 0x2

    new-array v0, v0, [I

    const-string v1, "cm"

    const-string v2, "feet"

    .line 378
    invoke-virtual {p0, p1, v1, v2}, Lcom/chipsea/code/util/StandardUtil;->getExchangeLength(FLjava/lang/String;Ljava/lang/String;)F

    move-result p1

    float-to-int v1, p1

    int-to-float v2, v1

    sub-float/2addr p1, v2

    const/high16 v2, 0x41400000    # 12.0f

    mul-float p1, p1, v2

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 381
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v1, 0x1

    aput p1, v0, v1

    .line 382
    aget p1, v0, v1

    const/16 v3, 0xc

    if-ne p1, v3, :cond_29

    .line 383
    aget p1, v0, v2

    add-int/2addr p1, v1

    aput p1, v0, v2

    aput v2, v0, v1

    :cond_29
    return-object v0
.end method

.method public csDeviceDataToRoleDataInfo(Lcom/chipsea/btlib/model/device/CsDevice;I)Lcom/chipsea/mode/RoleDataInfo;
    .registers 7

    .line 726
    new-instance v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    const-string v1, "0000-00-00 00:00:00"

    const/4 v2, 0x0

    if-nez p2, :cond_2a

    .line 730
    check-cast p1, Lcom/chipsea/btlib/model/device/CsWeigher;

    .line 731
    invoke-virtual {v0, v2}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    .line 732
    invoke-virtual {v0, v2}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    .line 733
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsWeigher;->getWeight()D

    move-result-wide p1

    double-to-float p1, p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    .line 734
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    invoke-static {p1}, Lcom/chipsea/code/util/TimeUtil;->dateTimeChange(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    .line 735
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    goto :goto_9a

    .line 738
    :cond_2a
    check-cast p1, Lcom/chipsea/btlib/model/device/CsFatScale;

    .line 739
    invoke-virtual {v0, v2}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    .line 740
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getRoleId()I

    move-result p2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    .line 741
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWeight()D

    move-result-wide v2

    double-to-float p2, v2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    .line 742
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getAxunge()D

    move-result-wide v2

    double-to-float p2, v2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    .line 743
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getAge()D

    move-result-wide v2

    double-to-float p2, v2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    .line 744
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getBone()D

    move-result-wide v2

    double-to-float p2, v2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    .line 745
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getBmr()D

    move-result-wide v2

    double-to-float p2, v2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    .line 746
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getMuscle()D

    move-result-wide v2

    double-to-float p2, v2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    .line 747
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getVisceral_fat()D

    move-result-wide v2

    double-to-float p2, v2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    .line 748
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getWater()D

    move-result-wide v2

    double-to-float p2, v2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    .line 749
    new-instance p2, Ljava/util/Date;

    invoke-direct {p2}, Ljava/util/Date;-><init>()V

    invoke-static {p2}, Lcom/chipsea/code/util/TimeUtil;->dateTimeChange(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    .line 750
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    .line 751
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getScaleProperty()B

    move-result p2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setScaleProperty(B)V

    .line 752
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getScaleWeight()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/chipsea/mode/RoleDataInfo;->setScaleWeight(Ljava/lang/String;)V

    .line 753
    invoke-virtual {p1}, Lcom/chipsea/btlib/model/device/CsFatScale;->getImpedance()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/chipsea/mode/RoleDataInfo;->setR1(F)V

    :goto_9a
    return-object v0
.end method

.method public fillFatWithImpedance(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V
    .registers 11

    .line 767
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8ba1\u7b97\u65f6\u7684\u89d2\u8272\u4fe1\u606f:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "role"

    invoke-static {v1, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 768
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v1

    float-to-double v1, v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/chipsea/code/util/StandardUtil;->getBMI(ID)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    .line 769
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    .line 770
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    .line 771
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u5973"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setSex(I)V

    .line 772
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setHeight(I)V

    .line 773
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setAge(I)V

    .line 774
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_7f

    .line 775
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v2

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v3

    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/chipsea/code/util/TimeUtil;->getAgeThroughBirthday(Ljava/lang/String;)I

    move-result v4

    invoke-static {v0, v2, v3, v4}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBMR(Ljava/lang/String;FII)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    .line 777
    :cond_7f
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getR1()F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_88

    return-void

    .line 778
    :cond_88
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSex()I

    move-result v0

    int-to-byte v5, v0

    .line 779
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAge()I

    move-result v6

    .line 780
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v4

    .line 781
    invoke-virtual {p2}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result p2

    int-to-float v3, p2

    const/4 p2, 0x5

    if-le v6, p2, :cond_e9

    .line 783
    new-instance p2, Lcom/chipsea/code/algorithm/CsAlgoBuilder;

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getR1()F

    move-result v7

    move-object v2, p2

    invoke-direct/range {v2 .. v7}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;-><init>(FFBIF)V

    .line 784
    invoke-virtual {p2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBFR()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    .line 785
    invoke-virtual {p2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getVFR()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    .line 786
    invoke-virtual {p2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getTFR()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    .line 788
    invoke-virtual {p2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getMSW()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    .line 789
    invoke-virtual {p2, v1}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getSLMPercent(F)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    .line 790
    invoke-virtual {p2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBMR()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    .line 791
    invoke-virtual {p2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBodyAge()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    .line 792
    invoke-virtual {p2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getScore()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Lcom/chipsea/mode/RoleDataInfo;->setScore(I)V

    .line 793
    invoke-virtual {p2}, Lcom/chipsea/code/algorithm/CsAlgoBuilder;->getBW()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chipsea/mode/RoleDataInfo;->setBw(F)V

    goto :goto_fe

    .line 795
    :cond_e9
    invoke-virtual {p1, v1}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    .line 796
    invoke-virtual {p1, v1}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    .line 797
    invoke-virtual {p1, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    .line 798
    invoke-virtual {p1, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    .line 799
    invoke-virtual {p1, v1}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    .line 800
    invoke-virtual {p1, v1}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    .line 801
    invoke-virtual {p1, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    :goto_fe
    return-void
.end method

.method public fillFatWithImpedance(Ljava/util/ArrayList;Lcom/chipsea/mode/RoleInfo;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chipsea/mode/RoleDataInfo;",
            ">;",
            "Lcom/chipsea/mode/RoleInfo;",
            ")V"
        }
    .end annotation

    .line 761
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/RoleDataInfo;

    .line 762
    invoke-virtual {p0, v0, p2}, Lcom/chipsea/code/util/StandardUtil;->fillFatWithImpedance(Lcom/chipsea/mode/RoleDataInfo;Lcom/chipsea/mode/RoleInfo;)V

    goto :goto_4

    :cond_14
    return-void
.end method

.method public getAxungeStandard()[F
    .registers 7

    .line 446
    iget-object v0, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    .line 447
    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 448
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v1

    const-string v2, "yy"

    .line 449
    invoke-static {v2}, Lcom/chipsea/code/util/TimeUtil;->getCurrentTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 450
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 451
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    const-string v3, "-"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v2, v0

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 453
    iget-object v4, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/leaone/btcontrol/code/R$string;->man:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v4, 0x1e

    const/4 v5, 0x1

    if-eqz v1, :cond_58

    if-gt v2, v4, :cond_4e

    const v1, 0x4188cccd    # 17.1f

    aput v1, v0, v3

    const/high16 v1, 0x41b00000    # 22.0f

    aput v1, v0, v5

    goto :goto_6a

    :cond_4e
    const v1, 0x4198cccd    # 19.1f

    aput v1, v0, v3

    const/high16 v1, 0x41c00000    # 24.0f

    aput v1, v0, v5

    goto :goto_6a

    :cond_58
    const v1, 0x41b8cccd    # 23.1f

    if-gt v2, v4, :cond_64

    aput v1, v0, v3

    const/high16 v1, 0x41e00000    # 28.0f

    aput v1, v0, v5

    goto :goto_6a

    :cond_64
    aput v1, v0, v3

    const/high16 v1, 0x41f00000    # 30.0f

    aput v1, v0, v5

    :goto_6a
    return-object v0
.end method

.method public getBMI(ID)F
    .registers 8

    if-eqz p1, :cond_13

    double-to-int v0, p2

    if-nez v0, :cond_6

    goto :goto_13

    :cond_6
    int-to-double v0, p1

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    mul-double v0, v0, v0

    div-double/2addr p2, v0

    double-to-float p1, p2

    .line 714
    invoke-static {p1}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result p1

    return p1

    :cond_13
    :goto_13
    const/4 p1, 0x0

    return p1
.end method

.method public getBMIStandard()[F
    .registers 2

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 604
    fill-array-data v0, :array_8

    return-object v0

    nop

    :array_8
    .array-data 4
        0x41940000    # 18.5f
        0x41bf3333    # 23.9f
    .end array-data
.end method

.method public getBabyWeightStandard(Ljava/lang/String;I)[F
    .registers 12

    const/16 v0, 0x19

    new-array v0, v0, [F

    .line 646
    iget-object v1, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/leaone/btcontrol/code/R$string;->man:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    const p1, 0x406ccccd    # 3.7f

    goto :goto_1d

    :cond_1a
    const p1, 0x40666666    # 3.6f

    :goto_1d
    const/4 v1, 0x1

    const/4 v2, 0x1

    :goto_1f
    const/4 v3, 0x6

    if-gt v2, v3, :cond_32

    float-to-double v3, p1

    int-to-double v5, v2

    const-wide v7, 0x3fe3333333333333L    # 0.6

    mul-double v5, v5, v7

    add-double/2addr v3, v5

    double-to-float v3, v3

    .line 655
    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_32
    const/4 v2, 0x7

    :goto_33
    const/16 v3, 0xc

    if-gt v2, v3, :cond_44

    float-to-double v3, p1

    int-to-double v5, v2

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    mul-double v5, v5, v7

    add-double/2addr v3, v5

    double-to-float v3, v3

    .line 661
    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    .line 664
    :cond_44
    aget p1, v0, v3

    const/16 v2, 0xd

    :goto_48
    const/16 v3, 0x18

    if-gt v2, v3, :cond_5a

    const v3, 0x3e555555

    add-int/lit8 v4, v2, -0xc

    int-to-float v4, v4

    mul-float v4, v4, v3

    add-float/2addr v4, p1

    .line 667
    aput v4, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_48

    :cond_5a
    const/high16 v2, 0x40200000    # 2.5f

    add-float/2addr p1, v2

    const v2, 0x3e2aaaab

    if-ne p2, v1, :cond_6e

    const/4 v4, 0x1

    :goto_63
    if-gt v4, v3, :cond_6e

    int-to-float v5, v4

    mul-float v5, v5, v2

    add-float/2addr v5, p1

    .line 674
    aput v5, v0, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_63

    :cond_6e
    const/4 v4, 0x2

    if-ne p2, v4, :cond_7f

    const/high16 p2, 0x40800000    # 4.0f

    add-float/2addr p1, p2

    :goto_74
    if-gt v1, v3, :cond_7f

    int-to-float p2, v1

    mul-float p2, p2, v2

    add-float/2addr p2, p1

    .line 682
    aput p2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_74

    :cond_7f
    return-object v0
.end method

.method public getBmrStandard()[F
    .registers 5

    .line 563
    iget-object v0, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    .line 564
    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 565
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v1

    const-string v2, "yy"

    .line 566
    invoke-static {v2}, Lcom/chipsea/code/util/TimeUtil;->getCurrentTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 567
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 568
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    const-string v3, "-"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v2, v0

    .line 570
    iget-object v0, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v3, Lcom/leaone/btcontrol/code/R$string;->man:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x1e

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 588
    fill-array-data v0, :array_44

    return-object v0

    nop

    :array_44
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public getBodyAgeStandard()[F
    .registers 5

    .line 611
    iget-object v0, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    .line 612
    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 613
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v1

    const-string v2, "yy"

    .line 614
    invoke-static {v2}, Lcom/chipsea/code/util/TimeUtil;->getCurrentTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 615
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 616
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    const-string v3, "-"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v2, v0

    .line 618
    iget-object v0, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v3, Lcom/leaone/btcontrol/code/R$string;->man:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x1e

    const/4 v0, 0x0

    return-object v0
.end method

.method public getBoneStandard()[F
    .registers 7

    .line 477
    iget-object v0, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    .line 478
    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 479
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v1

    const-string v2, "yy"

    .line 480
    invoke-static {v2}, Lcom/chipsea/code/util/TimeUtil;->getCurrentTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 481
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 482
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    const-string v3, "-"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v2, v0

    const/4 v0, 0x2

    new-array v0, v0, [F

    const v4, 0x3fd9999a    # 1.7f

    aput v4, v0, v3

    .line 485
    iget-object v3, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcom/leaone/btcontrol/code/R$string;->man:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v3, 0x4019999a    # 2.4f

    const/4 v5, 0x1

    if-eqz v1, :cond_63

    const/16 v1, 0x36

    if-gt v2, v1, :cond_4f

    aput v3, v0, v5

    goto :goto_7a

    :cond_4f
    const/16 v1, 0x37

    if-lt v2, v1, :cond_5d

    const/16 v1, 0x4b

    if-gt v2, v1, :cond_5d

    const v1, 0x40333333    # 2.8f

    aput v1, v0, v5

    goto :goto_7a

    :cond_5d
    const v1, 0x40466666    # 3.1f

    aput v1, v0, v5

    goto :goto_7a

    :cond_63
    const/16 v1, 0x27

    if-gt v2, v1, :cond_6a

    aput v4, v0, v5

    goto :goto_7a

    :cond_6a
    const/16 v1, 0x28

    if-lt v2, v1, :cond_78

    const/16 v1, 0x3c

    if-gt v2, v1, :cond_78

    const v1, 0x40066666    # 2.1f

    aput v1, v0, v5

    goto :goto_7a

    :cond_78
    aput v3, v0, v5

    :goto_7a
    return-object v0
.end method

.method public getExchangeLength(FLjava/lang/String;Ljava/lang/String;)F
    .registers 11

    const-string v0, "cm"

    .line 401
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "feet"

    const-string v3, "inch"

    const-wide v4, 0x3fd9374bc6a7ef9eL    # 0.394

    if-eqz v1, :cond_29

    .line 402
    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1f

    float-to-double p1, p1

    mul-double p1, p1, v4

    const-wide/high16 v0, 0x4028000000000000L    # 12.0

    div-double/2addr p1, v0

    :goto_1d
    double-to-float p1, p1

    goto :goto_59

    .line 404
    :cond_1f
    invoke-virtual {p3, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_59

    float-to-double p1, p1

    mul-double p1, p1, v4

    goto :goto_1d

    .line 407
    :cond_29
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/high16 v6, 0x41400000    # 12.0f

    if-eqz v1, :cond_42

    .line 408
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3a

    :goto_37
    float-to-double p1, p1

    div-double/2addr p1, v4

    goto :goto_1d

    .line 410
    :cond_3a
    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_59

    div-float/2addr p1, v6

    goto :goto_59

    .line 413
    :cond_42
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_59

    .line 414
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_51

    mul-float p1, p1, v6

    goto :goto_37

    .line 416
    :cond_51
    invoke-virtual {p3, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_59

    mul-float p1, p1, v6

    :cond_59
    :goto_59
    return p1
.end method

.method public getExchangeWeight(FLjava/lang/String;Ljava/lang/String;)F
    .registers 7

    const-string v0, "KG"

    .line 354
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "LB"

    if-eqz v1, :cond_1a

    .line 355
    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_15

    .line 356
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2LB(F)F

    move-result p1

    goto :goto_2f

    .line 357
    :cond_15
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    goto :goto_2f

    .line 360
    :cond_1a
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2f

    .line 361
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2b

    .line 362
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->LB2KG(F)F

    move-result p1

    goto :goto_2f

    .line 363
    :cond_2b
    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    :cond_2f
    :goto_2f
    return p1
.end method

.method public getMotherWeightStandard()[F
    .registers 2

    const/16 v0, 0x29

    new-array v0, v0, [F

    .line 693
    fill-array-data v0, :array_8

    return-object v0

    :array_8
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f333333    # 0.7f
        0x3f666666    # 0.9f
        0x3f8ccccd    # 1.1f
        0x3fb33333    # 1.4f
        0x3fd9999a    # 1.7f
        0x40000000    # 2.0f
        0x40133333    # 2.3f
        0x402ccccd    # 2.7f
        0x40400000    # 3.0f
        0x4059999a    # 3.4f
        0x40733333    # 3.8f
        0x4089999a    # 4.3f
        0x40966666    # 4.7f
        0x40a33333    # 5.1f
        0x40b00000    # 5.5f
        0x40bccccd    # 5.9f
        0x40cccccd    # 6.4f
        0x40d9999a    # 6.8f
        0x40e66666    # 7.2f
        0x40eccccd    # 7.4f
        0x40f66666    # 7.7f
        0x4101999a    # 8.1f
        0x41066666    # 8.4f
        0x410ccccd    # 8.8f
        0x4111999a    # 9.1f
        0x41180000    # 9.5f
        0x41200000    # 10.0f
        0x41266666    # 10.4f
        0x41280000    # 10.5f
        0x41300000    # 11.0f
        0x4134cccd    # 11.3f
    .end array-data
.end method

.method public getMuscleStandard()[F
    .registers 5

    .line 511
    iget-object v0, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    .line 512
    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 513
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [F

    .line 518
    iget-object v2, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/leaone/btcontrol/code/R$string;->man:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_2e

    const/high16 v0, 0x41f80000    # 31.0f

    aput v0, v1, v3

    const/high16 v0, 0x42080000    # 34.0f

    aput v0, v1, v2

    goto :goto_36

    :cond_2e
    const/high16 v0, 0x41c80000    # 25.0f

    aput v0, v1, v3

    const/high16 v0, 0x41d80000    # 27.0f

    aput v0, v1, v2

    :goto_36
    return-object v1
.end method

.method public getUVIStandard()[F
    .registers 2

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 596
    fill-array-data v0, :array_8

    return-object v0

    nop

    :array_8
    .array-data 4
        0x3f800000    # 1.0f
        0x41100000    # 9.0f
    .end array-data
.end method

.method public getWaterStandard()[F
    .registers 7

    .line 532
    iget-object v0, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    .line 533
    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getRoleInfo()Lcom/chipsea/mode/RoleInfo;

    move-result-object v0

    .line 534
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v1

    const-string v2, "yy"

    .line 535
    invoke-static {v2}, Lcom/chipsea/code/util/TimeUtil;->getCurrentTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 536
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 537
    invoke-virtual {v0}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    const-string v3, "-"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v2, v0

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 539
    iget-object v4, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/leaone/btcontrol/code/R$string;->man:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v4, 0x1e

    const/4 v5, 0x1

    if-eqz v1, :cond_59

    if-gt v2, v4, :cond_4e

    const v1, 0x42566666    # 53.6f

    aput v1, v0, v3

    const/high16 v1, 0x42640000    # 57.0f

    aput v1, v0, v5

    goto :goto_6e

    :cond_4e
    const v1, 0x42513333    # 52.3f

    aput v1, v0, v3

    const v1, 0x425e6666    # 55.6f

    aput v1, v0, v5

    goto :goto_6e

    :cond_59
    if-gt v2, v4, :cond_65

    const/high16 v1, 0x42460000    # 49.5f

    aput v1, v0, v3

    const v1, 0x4253999a    # 52.9f

    aput v1, v0, v5

    goto :goto_6e

    :cond_65
    const v1, 0x42406666    # 48.1f

    aput v1, v0, v3

    const/high16 v1, 0x424e0000    # 51.5f

    aput v1, v0, v5

    :goto_6e
    return-object v0
.end method

.method public getWeightExchangeInteger(F)I
    .registers 6

    const/high16 v0, 0x40a00000    # 5.0f

    div-float v0, p1, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float v2, p1, v1

    cmpg-float v2, v2, v1

    if-gtz v2, :cond_1d

    float-to-double v2, v0

    .line 330
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-float v0, v2

    cmpl-float p1, v0, v1

    if-lez p1, :cond_2d

    div-float/2addr v0, v1

    float-to-double v2, v0

    .line 332
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    goto :goto_2a

    :cond_1d
    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr p1, v2

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_2d

    div-float/2addr v0, v1

    float-to-double v2, v0

    .line 336
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    :goto_2a
    double-to-float p1, v2

    mul-float v0, p1, v1

    :cond_2d
    float-to-int p1, v0

    mul-int/lit8 p1, p1, 0x5

    return p1
.end method

.method public getWeightExchangeUnit()I
    .registers 4

    .line 173
    iget-object v0, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v0

    .line 174
    sget v1, Lcom/leaone/btcontrol/code/R$string;->kilo:I

    const/16 v2, 0x579

    if-ne v0, v2, :cond_13

    .line 179
    sget v1, Lcom/leaone/btcontrol/code/R$string;->pounds:I

    goto :goto_19

    :cond_13
    const/16 v2, 0x57b

    if-ne v0, v2, :cond_19

    .line 181
    sget v1, Lcom/leaone/btcontrol/code/R$string;->st:I

    :cond_19
    :goto_19
    return v1
.end method

.method public getWeightExchangeValue(F)F
    .registers 4

    .line 193
    iget-object v0, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v0

    const/16 v1, 0x57a

    if-ne v0, v1, :cond_13

    .line 195
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2JIN(F)F

    move-result p1

    goto :goto_1b

    :cond_13
    const/16 v1, 0x579

    if-ne v0, v1, :cond_1b

    .line 199
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2LB(F)F

    move-result p1

    .line 201
    :cond_1b
    :goto_1b
    invoke-static {p1}, Lcom/chipsea/code/util/DecimalFormatUtils;->getOneFloat(F)F

    move-result p1

    return p1
.end method

.method public getWeightExchangeValue(FLjava/lang/String;B)Ljava/lang/String;
    .registers 8

    .line 213
    invoke-static {p3}, Lcom/chipsea/btlib/util/BytesUtil;->getDigit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    move-result-object v0

    .line 214
    invoke-static {p3}, Lcom/chipsea/btlib/util/BytesUtil;->getUnit(B)Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    move-result-object p3

    .line 215
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->KG:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    .line 218
    iget-object v2, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chipsea/code/util/PrefsUtil;->getIntWeightUnit()I

    move-result v2

    const/16 v3, 0x57a

    if-ne v2, v3, :cond_1f

    .line 221
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->JIN:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    .line 222
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2JIN(F)F

    move-result v2

    goto :goto_31

    :cond_1f
    const/16 v3, 0x579

    if-ne v2, v3, :cond_2a

    .line 224
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->LB:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    .line 225
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2LB(F)F

    move-result v2

    goto :goto_31

    :cond_2a
    const/16 v3, 0x57b

    if-ne v2, v3, :cond_30

    .line 227
    sget-object v1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->ST:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    :cond_30
    move v2, p1

    :goto_31
    const/4 v3, 0x1

    if-ne v1, p3, :cond_3d

    if-eqz p2, :cond_3d

    .line 233
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-lez p3, :cond_3d

    const/4 v3, 0x0

    :cond_3d
    if-eqz v3, :cond_88

    .line 241
    new-instance p2, Ljava/text/DecimalFormatSymbols;

    invoke-direct {p2}, Ljava/text/DecimalFormatSymbols;-><init>()V

    const/16 p3, 0x2e

    .line 242
    invoke-virtual {p2, p3}, Ljava/text/DecimalFormatSymbols;->setDecimalSeparator(C)V

    .line 244
    sget-object p3, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;->ST:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Unit;

    if-ne v1, p3, :cond_52

    .line 245
    invoke-static {p1}, Lcom/chipsea/btlib/util/WeightUnitUtil;->KG2ST(F)Ljava/lang/String;

    move-result-object p2

    goto :goto_88

    .line 247
    :cond_52
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ZERO:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    if-ne v0, p1, :cond_6b

    .line 248
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    float-to-int p2, v2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_88

    .line 249
    :cond_6b
    sget-object p1, Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;->ONE:Lcom/chipsea/btlib/util/CsBtUtil_v11$Weight_Digit;

    if-ne v0, p1, :cond_7c

    .line 252
    new-instance p1, Ljava/text/DecimalFormat;

    const-string p3, "#0.0"

    invoke-direct {p1, p3, p2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    float-to-double p2, v2

    .line 253
    invoke-virtual {p1, p2, p3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p2

    goto :goto_88

    .line 257
    :cond_7c
    new-instance p1, Ljava/text/DecimalFormat;

    const-string p3, "#0.00"

    invoke-direct {p1, p3, p2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    float-to-double p2, v2

    .line 258
    invoke-virtual {p1, p2, p3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p2

    :cond_88
    :goto_88
    return-object p2
.end method

.method public getWeightStandard(F)[F
    .registers 5

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/high16 v1, 0x41940000    # 18.5f

    .line 428
    invoke-static {p1, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightFromBmi(FF)F

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 429
    iget-object v1, p0, Lcom/chipsea/code/util/StandardUtil;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/chipsea/code/util/LanguageUIUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_23

    const v1, 0x41bf3333    # 23.9f

    .line 430
    invoke-static {p1, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightFromBmi(FF)F

    move-result p1

    aput p1, v0, v2

    goto :goto_2b

    :cond_23
    const/high16 v1, 0x41c80000    # 25.0f

    .line 432
    invoke-static {p1, v1}, Lcom/chipsea/code/util/StandardUtil;->getWeightFromBmi(FF)F

    move-result p1

    aput p1, v0, v2

    :goto_2b
    return-object v0
.end method
