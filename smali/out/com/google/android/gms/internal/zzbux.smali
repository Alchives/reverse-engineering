.class public final Lcom/google/android/gms/internal/zzbux;
.super Ljava/lang/Object;


# static fields
.field private static zzhef:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static zzdg(Landroid/content/Context;)I
    .registers 5

    sget v0, Lcom/google/android/gms/internal/zzbux;->zzhef:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_66

    invoke-static {p0}, Lcom/google/android/gms/common/util/zzi;->zzcs(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 p0, 0x3

    :goto_c
    sput p0, Lcom/google/android/gms/internal/zzbux;->zzhef:I

    goto :goto_66

    :cond_f
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.google.android.tv"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_30

    const-string v1, "android.hardware.type.television"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_30

    const-string v1, "android.software.leanback"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_30

    :cond_2e
    const/4 v0, 0x0

    goto :goto_31

    :cond_30
    :goto_30
    const/4 v0, 0x1

    :goto_31
    if-eqz v0, :cond_36

    sput v2, Lcom/google/android/gms/internal/zzbux;->zzhef:I

    goto :goto_66

    :cond_36
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/common/util/zzi;->zza(Landroid/content/res/Resources;)Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-static {p0}, Lcom/google/android/gms/internal/zzbux;->zzdh(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_48

    const/4 p0, 0x1

    goto :goto_49

    :cond_48
    const/4 p0, 0x0

    :goto_49
    if-eqz p0, :cond_4d

    const/4 p0, 0x2

    goto :goto_c

    :cond_4d
    sget-object p0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_60

    sget-object p0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    const-string v0, "glass_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_60

    const/4 v2, 0x1

    :cond_60
    if-eqz v2, :cond_64

    const/4 p0, 0x6

    goto :goto_c

    :cond_64
    sput v3, Lcom/google/android/gms/internal/zzbux;->zzhef:I

    :cond_66
    :goto_66
    sget p0, Lcom/google/android/gms/internal/zzbux;->zzhef:I

    return p0
.end method

.method private static zzdh(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x1

    :try_start_1
    const-string v1, "phone"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getPhoneType()I

    move-result p0
    :try_end_d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1 .. :try_end_d} :catch_12

    if-eqz p0, :cond_10

    return v0

    :cond_10
    const/4 p0, 0x0

    return p0

    :catch_12
    move-exception p0

    const-string v1, "Fitness"

    const-string v2, "Unable to determine type of device, assuming phone."

    invoke-static {v1, v2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method
