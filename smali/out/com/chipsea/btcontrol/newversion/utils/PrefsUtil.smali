.class public Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;
.super Ljava/lang/Object;
.source "PrefsUtil.java"


# static fields
.field public static final SP_NAME:Ljava/lang/String; = "chipsea"

.field public static final TAG:Ljava/lang/String; = "PrefsUtil"

.field private static prefsUtil:Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;

.field private static sp_edit:Landroid/content/SharedPreferences$Editor;

.field private static sprefer:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "chipsea"

    const/4 v1, 0x0

    .line 28
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    sput-object p1, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    .line 29
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sput-object p1, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public static getVersionName(Landroid/content/Context;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 185
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "com.leaone.btcontrol.en"

    const/4 v1, 0x0

    .line 187
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 189
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    return-object p0
.end method

.method public static md5(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    :try_start_0
    const-string v0, "MD5"

    .line 203
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const-string v1, "UTF-8"

    .line 204
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 203
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0
    :try_end_10
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_10} :catch_41
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_10} :catch_38

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 211
    array-length v1, p0

    const/4 v2, 0x0

    :goto_1a
    if-ge v2, v1, :cond_33

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x10

    if-ge v3, v4, :cond_29

    const-string v4, "0"

    .line 213
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    :cond_29
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 216
    :cond_33
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_38
    move-exception p0

    .line 208
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Huh, UTF-8 should be supported?"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_41
    move-exception p0

    .line 206
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Huh, MD5 should be supported?"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static newInstance(Landroid/content/Context;)Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;
    .registers 3

    .line 35
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->prefsUtil:Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;

    if-nez v0, :cond_17

    .line 36
    const-class v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;

    monitor-enter v0

    .line 37
    :try_start_7
    sget-object v1, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->prefsUtil:Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;

    if-nez v1, :cond_12

    .line 38
    new-instance v1, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;

    invoke-direct {v1, p0}, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->prefsUtil:Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;

    .line 40
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw p0

    .line 42
    :cond_17
    :goto_17
    sget-object p0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->prefsUtil:Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;

    return-object p0
.end method


# virtual methods
.method public getValue(Ljava/lang/String;F)F
    .registers 4

    .line 95
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_9

    .line 96
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    return p1

    :cond_9
    return p2
.end method

.method public getValue(Ljava/lang/String;I)I
    .registers 4

    .line 53
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_9

    .line 54
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_9
    return p2
.end method

.method public getValue(Ljava/lang/String;J)J
    .registers 5

    .line 81
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_9

    .line 82
    invoke-interface {v0, p1, p2, p3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    return-wide p1

    :cond_9
    return-wide p2
.end method

.method public getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 67
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_9

    .line 68
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    return-object p2
.end method

.method public getValue(Ljava/lang/String;Z)Z
    .registers 4

    .line 109
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sprefer:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_9

    .line 110
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1

    :cond_9
    return p2
.end method

.method public setValue(Ljava/lang/String;F)V
    .registers 4

    .line 161
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_c

    .line 162
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 163
    sget-object p1, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_c
    return-void
.end method

.method public setValue(Ljava/lang/String;I)V
    .registers 4

    .line 122
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_c

    .line 123
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 124
    sget-object p1, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_c
    return-void
.end method

.method public setValue(Ljava/lang/String;J)V
    .registers 5

    .line 148
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_c

    .line 149
    invoke-interface {v0, p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 150
    sget-object p1, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_c
    return-void
.end method

.method public setValue(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 135
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_c

    .line 136
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 137
    sget-object p1, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_c
    return-void
.end method

.method public setValue(Ljava/lang/String;Z)V
    .registers 4

    .line 174
    sget-object v0, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_c

    .line 175
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 176
    sget-object p1, Lcom/chipsea/btcontrol/newversion/utils/PrefsUtil;->sp_edit:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_c
    return-void
.end method
