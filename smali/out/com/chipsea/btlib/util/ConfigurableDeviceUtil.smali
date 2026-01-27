.class public Lcom/chipsea/btlib/util/ConfigurableDeviceUtil;
.super Ljava/lang/Object;
.source "ConfigurableDeviceUtil.java"


# static fields
.field private static final CONNECT_MODE:Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

.field private static final TAG:Ljava/lang/String; = "CsBtUtil_v11"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;->Alway_Conn:Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    sput-object v0, Lcom/chipsea/btlib/util/ConfigurableDeviceUtil;->CONNECT_MODE:Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static IsContinuousScann(Z)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_4c

    .line 18
    sget-object p0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "samsung"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/16 v1, 0x17

    if-eqz p0, :cond_2e

    .line 19
    sget-object p0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v2, "SM-G9300"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1e

    goto :goto_4d

    .line 21
    :cond_1e
    sget-object p0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v2, "SM-G9008"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_29

    goto :goto_4d

    .line 23
    :cond_29
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le p0, v1, :cond_4c

    goto :goto_4d

    .line 26
    :cond_2e
    sget-object p0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v2, "yanbochuang"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_47

    .line 27
    sget-object p0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v1, "A106"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4c

    goto :goto_4d

    .line 30
    :cond_47
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le p0, v1, :cond_4c

    goto :goto_4d

    :cond_4c
    const/4 v0, 0x1

    :goto_4d
    return v0
.end method

.method public static getConnectMode()Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;
    .registers 3

    .line 65
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;->FSAC:Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    .line 66
    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "xiaomi"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 67
    sget-object v1, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    const-string v2, "HM"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 68
    sget-object v0, Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;->Alway_Conn:Lcom/chipsea/btlib/util/CsBtUtil_v11$CONNECT_MODE;

    :cond_1c
    return-object v0
.end method
