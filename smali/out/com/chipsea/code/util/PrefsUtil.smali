.class public Lcom/chipsea/code/util/PrefsUtil;
.super Ljava/lang/Object;
.source "PrefsUtil.java"


# static fields
.field public static final INCH:I = 0x579

.field public static final JIN:I = 0x57a

.field private static final KEY_APP_STATE:Ljava/lang/String; = "cur_app_state"

.field private static final KEY_BLUETOOTH_STATE:Ljava/lang/String; = "cur_bluetooth_state"

.field private static final KEY_GUIDE_ACTIVITY:Ljava/lang/String; = "cur_guide_view"

.field private static final KEY_LENGTH_UNIT:Ljava/lang/String; = "cur_length_int_set_unit"

.field private static final KEY_NETWORK_STATE:Ljava/lang/String; = "cur_network_state"

.field private static final KEY_PUSH_STATE:Ljava/lang/String; = "cur_push_state"

.field private static final KEY_TOKEN_STATE:Ljava/lang/String; = "cur_token_state"

.field private static final KEY_WEIGHT_UNIT:Ljava/lang/String; = "cur_weight_int_set_unit"

.field public static final METRIC:I = 0x578

.field public static final SP_NAME:Ljava/lang/String; = "chipsea"

.field public static final ST:I = 0x57b

.field public static final STATE_BLUETOOTH_BOUND:I = 0x1

.field public static final STATE_BLUETOOTH_UNBOUND:I = 0x0

.field public static final STATE_DEFAULT:I = 0x0

.field public static final STATE_LOGIN_APP_FIRST:I = 0x2

.field public static final STATE_NETWORK_DEFAULT:I = 0x0

.field public static final STATE_NETWORK_WIFI:I = 0x1

.field public static final STATE_OPEN_APP_FIRST:I = 0x1

.field public static final STATE_PUSH_NEW:I = 0x0

.field public static final STATE_PUSH_OPENED:I = 0x1

.field public static final TAG:Ljava/lang/String; = "PrefsUtil"

.field private static instance:Lcom/chipsea/code/util/PrefsUtil;

.field private static sp_edit:Landroid/content/SharedPreferences$Editor;

.field private static sprefer:Landroid/content/SharedPreferences;


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/chipsea/code/util/PrefsUtil;->context:Landroid/content/Context;

    const-string v0, "chipsea"

    const/4 v1, 0x0

    .line 39
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    sput-object p1, Lcom/chipsea/code/util/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    .line 40
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sput-object p1, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;
    .registers 2

    .line 47
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->instance:Lcom/chipsea/code/util/PrefsUtil;

    if-nez v0, :cond_b

    .line 48
    new-instance v0, Lcom/chipsea/code/util/PrefsUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/code/util/PrefsUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/util/PrefsUtil;->instance:Lcom/chipsea/code/util/PrefsUtil;

    .line 50
    :cond_b
    sget-object p0, Lcom/chipsea/code/util/PrefsUtil;->instance:Lcom/chipsea/code/util/PrefsUtil;

    return-object p0
.end method


# virtual methods
.method public getAccountInfo()Lcom/chipsea/mode/AccountInfo;
    .registers 4

    .line 75
    new-instance v0, Lcom/chipsea/mode/AccountInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/AccountInfo;-><init>()V

    const-string v1, "cur_account_id"

    const-string v2, "0"

    .line 76
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/AccountInfo;->setId(I)V

    const-string v1, "cur_account_company_id"

    .line 77
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/AccountInfo;->setCompany_id(I)V

    const-string v1, "cur_account_email"

    .line 79
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/AccountInfo;->setEmail(Ljava/lang/String;)V

    const-string v1, "cur_account_password"

    .line 80
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/AccountInfo;->setPassword(Ljava/lang/String;)V

    const-string v1, "cur_account_phone"

    .line 81
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/AccountInfo;->setPhone(Ljava/lang/String;)V

    const-string v1, "cur_account_qq"

    .line 82
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/AccountInfo;->setQq(Ljava/lang/String;)V

    const-string v1, "cur_account_sina_blog"

    .line 83
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/AccountInfo;->setSina_blog(Ljava/lang/String;)V

    const-string v1, "cur_account_grade_id"

    .line 85
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 84
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/AccountInfo;->setGrade_id(I)V

    const-string v1, "cur_account_last_login"

    .line 86
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/AccountInfo;->setLast_login(Ljava/lang/String;)V

    const-string v1, "cur_account_day"

    .line 87
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/AccountInfo;->setDays(I)V

    return-object v0
.end method

.method public getAppstate()I
    .registers 4

    .line 413
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    const-string v2, "cur_app_state"

    .line 414
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    :cond_c
    return v1
.end method

.method public getBluetoothState()I
    .registers 4

    .line 493
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    const-string v2, "cur_bluetooth_state"

    .line 494
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    :cond_c
    return v1
.end method

.method public getCategoryInfo()Lcom/chipsea/mode/json/JsonCategoryInfo;
    .registers 4

    .line 279
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    const-string v1, "cur_categoryInfo"

    const/4 v2, 0x0

    .line 280
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 281
    const-class v2, Lcom/chipsea/mode/json/JsonCategoryInfo;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chipsea/mode/json/JsonCategoryInfo;

    return-object v0
.end method

.method public getHeadInfo()Lcom/chipsea/mode/HeadInfo;
    .registers 4

    .line 257
    new-instance v0, Lcom/chipsea/mode/HeadInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/HeadInfo;-><init>()V

    const-string v1, "cur_head_token"

    const-string v2, ""

    .line 258
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/HeadInfo;->setToken(Ljava/lang/String;)V

    const-string v1, "cur_head_token_expirytime"

    .line 259
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/HeadInfo;->setToken_expirytime(Ljava/lang/String;)V

    const-string v1, "cur_head_device_id"

    .line 260
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/HeadInfo;->setDevice_id(Ljava/lang/String;)V

    const-string v1, "cur_head_user_agent"

    .line 261
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/HeadInfo;->setUser_agent(Ljava/lang/String;)V

    return-object v0
.end method

.method public getIntLengthUnit()I
    .registers 4

    .line 375
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    const/16 v1, 0x578

    if-eqz v0, :cond_d

    const-string v2, "cur_length_int_set_unit"

    .line 376
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    :cond_d
    return v1
.end method

.method public getIntWeightUnit()I
    .registers 4

    .line 397
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    const/16 v1, 0x578

    if-eqz v0, :cond_d

    const-string v2, "cur_weight_int_set_unit"

    .line 398
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    :cond_d
    return v1
.end method

.method public getMainRoleInfo()Lcom/chipsea/mode/RoleInfo;
    .registers 4

    .line 170
    new-instance v0, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    const-string v1, "cur_main_role_id"

    const-string v2, "0"

    .line 171
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setId(I)V

    const-string v1, "cur_main_role_account_id"

    .line 172
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setAccount_id(I)V

    const-string v1, "cur_main_role_nickname"

    .line 174
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    const-string v1, "cur_main_role_height"

    .line 175
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    const-string v1, "cur_main_role_sex"

    .line 176
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    const-string v1, "cur_main_role_birthday"

    .line 177
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setBirthday(Ljava/lang/String;)V

    const-string v1, "cur_main_role_create_time"

    .line 178
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setCreate_time(Ljava/lang/String;)V

    const-string v1, "cur_main_role_modify_time"

    .line 179
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setModify_time(Ljava/lang/String;)V

    const-string v1, "cur_main_role_current_state"

    .line 180
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setCurrent_state(I)V

    const-string v1, "cur_main_role_period_time"

    .line 182
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setPeriod_time(Ljava/lang/String;)V

    const-string v1, "cur_main_role_icon_image_path"

    .line 183
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_path(Ljava/lang/String;)V

    const-string v1, "cur_main_role_icon_image_create_time"

    .line 184
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_create_time(Ljava/lang/String;)V

    const-string v1, "cur_main_role_sync_time"

    .line 186
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setSync_time(Ljava/lang/String;)V

    const-string v1, "cur_main_role_weight_goal"

    .line 187
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setWeight_goal(F)V

    return-object v0
.end method

.method public getNetworkState()I
    .registers 4

    .line 517
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    const-string v2, "cur_network_state"

    .line 518
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    :cond_c
    return v1
.end method

.method public getPrivacyAgreementStatus()Z
    .registers 3

    const-string v0, "baby_PrivacyAgreementStatus"

    const/4 v1, 0x0

    .line 538
    invoke-virtual {p0, v0, v1}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getProductMap()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chipsea/mode/json/JsonProductInfo;",
            ">;"
        }
    .end annotation

    .line 302
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    const-string v1, "cur_fproduct_info_map"

    const-string v2, "{}"

    .line 303
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 304
    new-instance v2, Lcom/chipsea/code/util/PrefsUtil$2;

    invoke-direct {v2, p0}, Lcom/chipsea/code/util/PrefsUtil$2;-><init>(Lcom/chipsea/code/util/PrefsUtil;)V

    .line 305
    invoke-virtual {v2}, Lcom/chipsea/code/util/PrefsUtil$2;->getType()Ljava/lang/reflect/Type;

    move-result-object v2

    .line 304
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method public getPushstate()I
    .registers 4

    .line 339
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    const-string v2, "cur_push_state"

    .line 340
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    :cond_c
    return v1
.end method

.method public getRoleData()Lcom/chipsea/mode/RoleDataInfo;
    .registers 6

    .line 219
    new-instance v0, Lcom/chipsea/mode/RoleDataInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleDataInfo;-><init>()V

    const-string v1, "cur_role_data_sync_time"

    const-string v2, "0"

    .line 220
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setSync_time(Ljava/lang/String;)V

    const-string v1, "cur_role_data_id"

    .line 221
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    int-to-long v3, v1

    invoke-virtual {v0, v3, v4}, Lcom/chipsea/mode/RoleDataInfo;->setId(J)V

    const-string v1, "cur_role_data_account_id"

    .line 222
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setAccount_id(I)V

    const-string v1, "cur_role_data_role_id"

    .line 225
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 224
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setRole_id(I)V

    const-string v1, "cur_role_data_weight"

    .line 226
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight(F)V

    const-string v1, "cur_role_data_bmi"

    .line 227
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBmi(F)V

    const-string v1, "cur_role_data_axunge"

    .line 228
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setAxunge(F)V

    const-string v1, "cur_role_data_bone"

    .line 229
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBone(F)V

    const-string v1, "cur_role_data_muscle"

    .line 230
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setMuscle(F)V

    const-string v1, "cur_role_data_water"

    .line 231
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWater(F)V

    const-string v1, "cur_role_data_metabolism"

    .line 232
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setMetabolism(F)V

    const-string v1, "cur_role_data_body_age"

    .line 234
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setBody_age(F)V

    const-string v1, "cur_role_data_viscera"

    .line 237
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    .line 236
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setViscera(F)V

    const-string v1, "cur_role_data_data_time"

    .line 238
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleDataInfo;->setWeight_time(Ljava/lang/String;)V

    return-object v0
.end method

.method public getRoleInfo()Lcom/chipsea/mode/RoleInfo;
    .registers 4

    .line 121
    new-instance v0, Lcom/chipsea/mode/RoleInfo;

    invoke-direct {v0}, Lcom/chipsea/mode/RoleInfo;-><init>()V

    const-string v1, "cur_role_id"

    const-string v2, "0"

    .line 123
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setId(I)V

    const-string v1, "cur_role_account_id"

    .line 125
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 124
    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setAccount_id(I)V

    const-string v1, "cur_role_nickname"

    .line 126
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setNickname(Ljava/lang/String;)V

    const-string v1, "cur_role_height"

    .line 127
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setHeight(I)V

    const-string v1, "cur_role_sex"

    .line 128
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setSex(Ljava/lang/String;)V

    const-string v1, "cur_role_birthday"

    .line 129
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setBirthday(Ljava/lang/String;)V

    const-string v1, "cur_role_create_time"

    .line 130
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setCreate_time(Ljava/lang/String;)V

    const-string v1, "cur_role_modify_time"

    .line 131
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setModify_time(Ljava/lang/String;)V

    const-string v1, "cur_role_current_state"

    .line 132
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setCurrent_state(I)V

    const-string v1, "cur_role_period_time"

    .line 134
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setPeriod_time(Ljava/lang/String;)V

    const-string v1, "cur_role_icon_image_path"

    .line 135
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_path(Ljava/lang/String;)V

    const-string v1, "cur_role_icon_image_create_time"

    .line 136
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setIcon_image_create_time(Ljava/lang/String;)V

    const-string v1, "cur_role_sync_time"

    .line 138
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setSync_time(Ljava/lang/String;)V

    const-string v1, "cur_role_weight_goal"

    .line 139
    invoke-virtual {p0, v1, v2}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/RoleInfo;->setWeight_goal(F)V

    return-object v0
.end method

.method public getUser_agent()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 310
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chipsea/code/util/PrefsUtil;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 311
    invoke-virtual {p0}, Lcom/chipsea/code/util/PrefsUtil;->getVersionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " (Android;"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 313
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ";"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getValue(Ljava/lang/String;I)I
    .registers 4

    .line 581
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_9

    .line 582
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_9
    return p2
.end method

.method public getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 568
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_9

    .line 569
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    return-object p2
.end method

.method public getValue(Ljava/lang/String;Z)Z
    .registers 4

    .line 546
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_9

    .line 547
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1

    :cond_9
    return p2
.end method

.method public getVersionName()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 322
    iget-object v0, p0, Lcom/chipsea/code/util/PrefsUtil;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 324
    iget-object v1, p0, Lcom/chipsea/code/util/PrefsUtil;->context:Landroid/content/Context;

    .line 325
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 324
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 326
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public isGuided(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public isTokenOver()Z
    .registers 4

    .line 435
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    const-string v2, "cur_token_state"

    .line 436
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    :cond_c
    return v1
.end method

.method public setAccountInfo(Lcom/chipsea/mode/AccountInfo;)V
    .registers 5

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/AccountInfo;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_account_id"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/AccountInfo;->getCompany_id()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_account_company_id"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p1}, Lcom/chipsea/mode/AccountInfo;->getEmail()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_account_email"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    invoke-virtual {p1}, Lcom/chipsea/mode/AccountInfo;->getPassword()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_account_password"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p1}, Lcom/chipsea/mode/AccountInfo;->getQq()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_account_qq"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-virtual {p1}, Lcom/chipsea/mode/AccountInfo;->getSina_blog()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_account_sina_blog"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p1}, Lcom/chipsea/mode/AccountInfo;->getPhone()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_account_phone"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/AccountInfo;->getGrade_id()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_account_grade_id"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/AccountInfo;->getDays()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cur_account_day"

    invoke-virtual {p0, v1, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    invoke-virtual {p1}, Lcom/chipsea/mode/AccountInfo;->getLast_login()Ljava/lang/String;

    move-result-object p1

    const-string v0, "cur_account_last_login"

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setAppstate(I)V
    .registers 4

    .line 423
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_e

    const-string v1, "cur_app_state"

    .line 424
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 425
    sget-object p1, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_e
    return-void
.end method

.method public setBluetoothState(I)V
    .registers 4

    .line 503
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_e

    const-string v1, "cur_bluetooth_state"

    .line 504
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 505
    sget-object p1, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_e
    return-void
.end method

.method public setCategoryInfo(Lcom/chipsea/mode/json/JsonCategoryInfo;)V
    .registers 3

    .line 271
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 272
    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "cur_categoryInfo"

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setHeadInfo(Lcom/chipsea/mode/HeadInfo;)V
    .registers 4

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/HeadInfo;->getToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cur_head_token"

    invoke-virtual {p0, v1, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    invoke-virtual {p1}, Lcom/chipsea/mode/HeadInfo;->getToken_expirytime()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cur_head_token_expirytime"

    invoke-virtual {p0, v1, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    invoke-virtual {p1}, Lcom/chipsea/mode/HeadInfo;->getDevice_id()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cur_head_device_id"

    invoke-virtual {p0, v1, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    invoke-virtual {p1}, Lcom/chipsea/mode/HeadInfo;->getUser_agent()Ljava/lang/String;

    move-result-object p1

    const-string v0, "cur_head_user_agent"

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setIntLengthUnit(I)V
    .registers 4

    .line 365
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_e

    const-string v1, "cur_length_int_set_unit"

    .line 366
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 367
    sget-object p1, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_e
    return-void
.end method

.method public setIntWeightUnit(I)V
    .registers 4

    .line 387
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_e

    const-string v1, "cur_weight_int_set_unit"

    .line 388
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 389
    sget-object p1, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_e
    return-void
.end method

.method public setIsGuided(Ljava/lang/String;)V
    .registers 5

    if-eqz p1, :cond_27

    const-string v0, ""

    .line 477
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_27

    :cond_b
    const-string v1, "cur_guide_view"

    .line 479
    invoke-virtual {p0, v1, v0}, Lcom/chipsea/code/util/PrefsUtil;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 480
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 481
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    :cond_27
    :goto_27
    return-void
.end method

.method public setMainRoleInfo(Lcom/chipsea/mode/RoleInfo;)V
    .registers 5

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_id"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_account_id"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_nickname"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_height"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_sex"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_birthday"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getCreate_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_create_time"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getModify_time()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_modify_time"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getCurrent_state()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_current_state"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getPeriod_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_period_time"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 159
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_icon_image_path"

    .line 158
    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 161
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_create_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_icon_image_create_time"

    .line 160
    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getSync_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_main_role_sync_time"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "cur_main_role_weight_goal"

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setNetworkState(I)V
    .registers 4

    .line 527
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_e

    const-string v1, "cur_network_state"

    .line 528
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 529
    sget-object p1, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_e
    return-void
.end method

.method public setPrivacyAgreementStatus(Z)V
    .registers 3

    const-string v0, "baby_PrivacyAgreementStatus"

    .line 534
    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public setProductMap(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chipsea/mode/json/JsonProductInfo;",
            ">;)V"
        }
    .end annotation

    .line 293
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 294
    new-instance v1, Lcom/chipsea/code/util/PrefsUtil$1;

    invoke-direct {v1, p0}, Lcom/chipsea/code/util/PrefsUtil$1;-><init>(Lcom/chipsea/code/util/PrefsUtil;)V

    .line 295
    invoke-virtual {v1}, Lcom/chipsea/code/util/PrefsUtil$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 294
    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;Ljava/lang/reflect/Type;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "cur_fproduct_info_map"

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPushstate(I)V
    .registers 4

    .line 349
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_e

    const-string v1, "cur_push_state"

    .line 350
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 351
    sget-object p1, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_e
    return-void
.end method

.method public setRoleData(Lcom/chipsea/mode/RoleDataInfo;)V
    .registers 6

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getId()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_id"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_weight"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWeight_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_data_time"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBmi()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_bmi"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAxunge()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_axunge"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBone()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_bone"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMuscle()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_muscle"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getWater()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_water"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getMetabolism()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_metabolism"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getBody_age()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_body_age"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getViscera()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_viscera"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getAccount_id()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_account_id"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getRole_id()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_data_role_id"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleDataInfo;->getSync_time()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "cur_role_data_sync_time"

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setRoleInfo(Lcom/chipsea/mode/RoleInfo;)V
    .registers 5

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_id"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getAccount_id()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_account_id"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getNickname()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_nickname"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getHeight()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_height"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getSex()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_sex"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getBirthday()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_birthday"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getCreate_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_create_time"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getModify_time()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_modify_time"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getCurrent_state()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_current_state"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getPeriod_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_period_time"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_path()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_icon_image_path"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 112
    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getIcon_image_create_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_icon_image_create_time"

    .line 111
    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getSync_time()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "cur_role_sync_time"

    invoke-virtual {p0, v2, v0}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chipsea/mode/RoleInfo;->getWeight_goal()F

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "cur_role_weight_goal"

    invoke-virtual {p0, v0, p1}, Lcom/chipsea/code/util/PrefsUtil;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setTokenOver(Z)V
    .registers 4

    .line 445
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_e

    const-string v1, "cur_token_state"

    .line 446
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 447
    sget-object p1, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_e
    return-void
.end method

.method public setValue(Ljava/lang/String;I)V
    .registers 4

    .line 602
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_c

    .line 603
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 604
    sget-object p1, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_c
    return-void
.end method

.method public setValue(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 590
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_c

    .line 591
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 592
    sget-object p1, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_c
    return-void
.end method

.method public setValue(Ljava/lang/String;Z)V
    .registers 4

    .line 559
    sget-object v0, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_c

    .line 560
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 561
    sget-object p1, Lcom/chipsea/code/util/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_c
    return-void
.end method
