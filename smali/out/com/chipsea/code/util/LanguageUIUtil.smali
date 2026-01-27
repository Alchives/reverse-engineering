.class public Lcom/chipsea/code/util/LanguageUIUtil;
.super Ljava/lang/Object;
.source "LanguageUIUtil.java"


# static fields
.field private static final AGREEMENT_CHINESE:Ljava/lang/String; = "file:///android_asset/html/agreement.html"

.field private static final AGREEMENT_ENGLISH:Ljava/lang/String; = "file:///android_asset/html/agreement_en.html"

.field private static final OFFICE_WEB_CHINESE:Ljava/lang/String; = "http://www.tookok.cn/OKOK1_3/ScaleOfficial/index-mobile.html"

.field private static final OFFICE_WEB_ENGLISH:Ljava/lang/String; = "http://tookok.cn/OKOK1_3/ScaleOfficial/app/index-mobile_en.html"

.field private static instance:Lcom/chipsea/code/util/LanguageUIUtil;

.field private static months:[Ljava/lang/String;


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    const-string v0, "Jan"

    const-string v1, "Feb"

    const-string v2, "Mar"

    const-string v3, "Apr"

    const-string v4, "May"

    const-string v5, "Jun"

    const-string v6, "Jul"

    const-string v7, "Aug"

    const-string v8, "Sep"

    const-string v9, "Oct"

    const-string v10, "Nov"

    const-string v11, "Dec"

    .line 11
    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chipsea/code/util/LanguageUIUtil;->months:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/chipsea/code/util/LanguageUIUtil;->context:Landroid/content/Context;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/LanguageUIUtil;
    .registers 2

    .line 25
    sget-object v0, Lcom/chipsea/code/util/LanguageUIUtil;->instance:Lcom/chipsea/code/util/LanguageUIUtil;

    if-nez v0, :cond_b

    .line 26
    new-instance v0, Lcom/chipsea/code/util/LanguageUIUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/code/util/LanguageUIUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/util/LanguageUIUtil;->instance:Lcom/chipsea/code/util/LanguageUIUtil;

    .line 28
    :cond_b
    sget-object p0, Lcom/chipsea/code/util/LanguageUIUtil;->instance:Lcom/chipsea/code/util/LanguageUIUtil;

    return-object p0
.end method


# virtual methods
.method public getDisplayLanguage()Ljava/lang/String;
    .registers 2

    .line 199
    iget-object v0, p0, Lcom/chipsea/code/util/LanguageUIUtil;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDoundBluetoothDrawbleResId()[I
    .registers 6

    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 99
    sget v2, Lcom/leaone/btcontrol/code/R$mipmap;->open_ble_image:I

    const/4 v3, 0x0

    aput v2, v1, v3

    sget v2, Lcom/leaone/btcontrol/code/R$mipmap;->bound_device_search:I

    const/4 v4, 0x1

    aput v2, v1, v4

    .line 100
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v2

    if-nez v2, :cond_90

    .line 102
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "polski"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    new-array v1, v0, [I

    .line 103
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->open_ble_image_polski:I

    aput v0, v1, v3

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->bound_device_search_polski:I

    aput v0, v1, v4

    goto :goto_90

    .line 104
    :cond_2a
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fran\u00e7ais"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_41

    new-array v1, v0, [I

    .line 105
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->open_ble_image_fr:I

    aput v0, v1, v3

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->bound_device_search_fr:I

    aput v0, v1, v4

    goto :goto_90

    .line 106
    :cond_41
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "espa\u00f1ol"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_58

    new-array v1, v0, [I

    .line 107
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->open_ble_image_es:I

    aput v0, v1, v3

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->bound_device_search_es:I

    aput v0, v1, v4

    goto :goto_90

    .line 108
    :cond_58
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "T\u00fcrk\u00e7e"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6f

    new-array v1, v0, [I

    .line 109
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->open_ble_image_tr:I

    aput v0, v1, v3

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->bound_device_search_tr:I

    aput v0, v1, v4

    goto :goto_90

    .line 110
    :cond_6f
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\ud55c\uad6d\uc5b4"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_86

    new-array v1, v0, [I

    .line 111
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->open_ble_image_ko:I

    aput v0, v1, v3

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->bound_device_search_ko:I

    aput v0, v1, v4

    goto :goto_90

    :cond_86
    new-array v1, v0, [I

    .line 113
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->open_ble_image_en:I

    aput v0, v1, v3

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->bound_device_search_en:I

    aput v0, v1, v4

    :cond_90
    :goto_90
    return-object v1
.end method

.method public getGuideDrawbleResId()[I
    .registers 8

    const/4 v0, 0x4

    new-array v1, v0, [I

    .line 62
    sget v2, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page1:I

    const/4 v3, 0x0

    aput v2, v1, v3

    sget v2, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page2:I

    const/4 v4, 0x1

    aput v2, v1, v4

    sget v2, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page3:I

    const/4 v5, 0x2

    aput v2, v1, v5

    sget v2, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page4:I

    const/4 v6, 0x3

    aput v2, v1, v6

    .line 65
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v2

    if-nez v2, :cond_ab

    .line 66
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "polski"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3c

    new-array v1, v0, [I

    .line 67
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page1_en:I

    aput v0, v1, v3

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page2_polski:I

    aput v0, v1, v4

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page3_polski:I

    aput v0, v1, v5

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page4_polski:I

    aput v0, v1, v6

    goto :goto_ab

    .line 70
    :cond_3c
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fran\u00e7ais"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5b

    new-array v1, v0, [I

    .line 71
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page1_fr:I

    aput v0, v1, v3

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page2_fr:I

    aput v0, v1, v4

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page3_fr:I

    aput v0, v1, v5

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page4_fr:I

    aput v0, v1, v6

    goto :goto_ab

    .line 74
    :cond_5b
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "espa\u00f1ol"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7a

    new-array v1, v0, [I

    .line 75
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page1_es:I

    aput v0, v1, v3

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page2_es:I

    aput v0, v1, v4

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page3_es:I

    aput v0, v1, v5

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page4_es:I

    aput v0, v1, v6

    goto :goto_ab

    .line 78
    :cond_7a
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "T\u00fcrk\u00e7e"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_99

    new-array v1, v0, [I

    .line 79
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page1_tr:I

    aput v0, v1, v3

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page2_tr:I

    aput v0, v1, v4

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page3_tr:I

    aput v0, v1, v5

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page4_tr:I

    aput v0, v1, v6

    goto :goto_ab

    :cond_99
    new-array v1, v0, [I

    .line 83
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page1_en:I

    aput v0, v1, v3

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page2_en:I

    aput v0, v1, v4

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page3_en:I

    aput v0, v1, v5

    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->guide_page4_en:I

    aput v0, v1, v6

    :cond_ab
    :goto_ab
    return-object v1
.end method

.method public getHtml()Ljava/lang/String;
    .registers 2

    .line 49
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "file:///android_asset/html/agreement.html"

    return-object v0

    :cond_9
    const-string v0, "file:///android_asset/html/agreement_en.html"

    return-object v0
.end method

.method public getMonths(I)Ljava/lang/String;
    .registers 3

    .line 32
    sget-object v0, Lcom/chipsea/code/util/LanguageUIUtil;->months:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getRoleDataEmptyDrawbleResId()I
    .registers 3

    .line 126
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->dynamic_empty_data_bg:I

    .line 127
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v1

    if-nez v1, :cond_55

    .line 128
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "polski"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 129
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->dynamic_empty_data_bg_polski:I

    goto :goto_55

    .line 130
    :cond_17
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "fran\u00e7ais"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 131
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->dynamic_empty_data_bg_fr:I

    goto :goto_55

    .line 132
    :cond_26
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "espa\u00f1ol"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 133
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->dynamic_empty_data_bg_es:I

    goto :goto_55

    .line 134
    :cond_35
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "T\u00fcrk\u00e7e"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 135
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->dynamic_empty_data_bg_tr:I

    goto :goto_55

    .line 136
    :cond_44
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\ud55c\uad6d\uc5b4"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 137
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->dynamic_empty_data_bg_ko:I

    goto :goto_55

    .line 139
    :cond_53
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->dynamic_empty_data_bg_en:I

    :cond_55
    :goto_55
    return v0
.end method

.method public getRoleEmptyDrawbleResId()I
    .registers 3

    .line 152
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->family_member_empty:I

    .line 153
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v1

    if-nez v1, :cond_55

    .line 154
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "polski"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 155
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->family_member_empty_polski:I

    goto :goto_55

    .line 156
    :cond_17
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "fran\u00e7ais"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 157
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->family_member_empty_fr:I

    goto :goto_55

    .line 158
    :cond_26
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "espa\u00f1ol"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 159
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->family_member_empty_es:I

    goto :goto_55

    .line 160
    :cond_35
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "T\u00fcrk\u00e7e"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 161
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->family_member_empty_tr:I

    goto :goto_55

    .line 162
    :cond_44
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\ud55c\uad6d\uc5b4"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 163
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->family_member_empty_ko:I

    goto :goto_55

    .line 165
    :cond_53
    sget v0, Lcom/leaone/btcontrol/code/R$mipmap;->family_member_empty_en:I

    :cond_55
    :goto_55
    return v0
.end method

.method public getWebUrl()Ljava/lang/String;
    .registers 2

    .line 36
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->isChinese()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "http://www.tookok.cn/OKOK1_3/ScaleOfficial/index-mobile.html"

    return-object v0

    :cond_9
    const-string v0, "http://tookok.cn/OKOK1_3/ScaleOfficial/app/index-mobile_en.html"

    return-object v0
.end method

.method public isChinese()Z
    .registers 3

    .line 177
    iget-object v0, p0, Lcom/chipsea/code/util/LanguageUIUtil;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 178
    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    .line 179
    sget-object v1, Ljava/util/Locale;->CHINESE:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isDanish()Z
    .registers 3

    .line 204
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Dansk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isJp()Z
    .registers 3

    .line 184
    iget-object v0, p0, Lcom/chipsea/code/util/LanguageUIUtil;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 185
    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    .line 186
    sget-object v1, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isKo()Z
    .registers 3

    .line 189
    iget-object v0, p0, Lcom/chipsea/code/util/LanguageUIUtil;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 190
    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    .line 191
    sget-object v1, Ljava/util/Locale;->KOREA:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isRussia()Z
    .registers 3

    .line 194
    iget-object v0, p0, Lcom/chipsea/code/util/LanguageUIUtil;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u0440\u0443\u0441\u0441\u043a\u0438\u0439"

    .line 195
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isTurkey()Z
    .registers 3

    .line 173
    invoke-virtual {p0}, Lcom/chipsea/code/util/LanguageUIUtil;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "T\u00fcrk\u00e7e"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
