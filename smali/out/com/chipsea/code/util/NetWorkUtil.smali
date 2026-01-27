.class public Lcom/chipsea/code/util/NetWorkUtil;
.super Ljava/lang/Object;
.source "NetWorkUtil.java"


# static fields
.field private static instance:Lcom/chipsea/code/util/NetWorkUtil;


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/chipsea/code/util/NetWorkUtil;->context:Landroid/content/Context;

    return-void
.end method

.method public static getConnectedType(Landroid/content/Context;)I
    .registers 2

    if-eqz p0, :cond_1b

    const-string v0, "connectivity"

    .line 179
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 181
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    if-eqz p0, :cond_1b

    .line 182
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 183
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getType()I

    move-result p0

    return p0

    :cond_1b
    const/4 p0, -0x1

    return p0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/NetWorkUtil;
    .registers 2

    .line 39
    sget-object v0, Lcom/chipsea/code/util/NetWorkUtil;->instance:Lcom/chipsea/code/util/NetWorkUtil;

    if-nez v0, :cond_b

    .line 40
    new-instance v0, Lcom/chipsea/code/util/NetWorkUtil;

    invoke-direct {v0, p0}, Lcom/chipsea/code/util/NetWorkUtil;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chipsea/code/util/NetWorkUtil;->instance:Lcom/chipsea/code/util/NetWorkUtil;

    .line 42
    :cond_b
    sget-object p0, Lcom/chipsea/code/util/NetWorkUtil;->instance:Lcom/chipsea/code/util/NetWorkUtil;

    return-object p0
.end method

.method public static isMobileConnected(Landroid/content/Context;)Z
    .registers 5

    const-string v0, "connectivity"

    .line 286
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 287
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    .line 290
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    :try_start_11
    const-string v2, "getMobileDataEnabled"

    const/4 v3, 0x0

    .line 292
    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 294
    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_1e} :catch_20

    move-object v1, p0

    goto :goto_24

    :catch_20
    move-exception p0

    .line 296
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 298
    :goto_24
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static isNetworkConnected(Landroid/content/Context;)Z
    .registers 2

    if-eqz p0, :cond_15

    const-string v0, "connectivity"

    .line 222
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 224
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    if-eqz p0, :cond_15

    .line 226
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result p0

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public static isWifiConnected(Landroid/content/Context;)Z
    .registers 2

    if-eqz p0, :cond_16

    const-string v0, "connectivity"

    .line 254
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    const/4 v0, 0x1

    .line 256
    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object p0

    if-eqz p0, :cond_16

    .line 258
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result p0

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static judgeNetWork(Landroid/content/Context;)Z
    .registers 3

    .line 205
    invoke-static {p0}, Lcom/chipsea/code/util/NetWorkUtil;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 206
    sget v0, Lcom/leaone/btcontrol/code/R$string;->err404:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    return v1

    :cond_d
    const/4 p0, 0x1

    return p0
.end method

.method public static setMobileDataStatus(Landroid/content/Context;Z)V
    .registers 8

    const-string v0, "connectivity"

    .line 73
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 86
    :try_start_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mService"

    .line 88
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 90
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 92
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 94
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "setMobileDataEnabled"

    new-array v3, v1, [Ljava/lang/Class;

    .line 96
    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 99
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v1, v1, [Ljava/lang/Object;

    .line 101
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_49
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8 .. :try_end_49} :catch_68
    .catch Ljava/lang/NoSuchFieldException; {:try_start_8 .. :try_end_49} :catch_63
    .catch Ljava/lang/SecurityException; {:try_start_8 .. :try_end_49} :catch_5e
    .catch Ljava/lang/NoSuchMethodException; {:try_start_8 .. :try_end_49} :catch_59
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_49} :catch_54
    .catch Ljava/lang/IllegalAccessException; {:try_start_8 .. :try_end_49} :catch_4f
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_8 .. :try_end_49} :catch_4a

    goto :goto_6c

    :catch_4a
    move-exception p0

    .line 116
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_6c

    :catch_4f
    move-exception p0

    .line 114
    invoke-virtual {p0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_6c

    :catch_54
    move-exception p0

    .line 112
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_6c

    :catch_59
    move-exception p0

    .line 110
    invoke-virtual {p0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    goto :goto_6c

    :catch_5e
    move-exception p0

    .line 108
    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_6c

    :catch_63
    move-exception p0

    .line 106
    invoke-virtual {p0}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    goto :goto_6c

    :catch_68
    move-exception p0

    .line 104
    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :goto_6c
    return-void
.end method

.method public static setWiFiStatus(Landroid/content/Context;Z)V
    .registers 3

    if-eqz p0, :cond_d

    const-string v0, "wifi"

    .line 51
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 52
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    :cond_d
    return-void
.end method


# virtual methods
.method public getConnectedType()I
    .registers 3

    .line 190
    iget-object v0, p0, Lcom/chipsea/code/util/NetWorkUtil;->context:Landroid/content/Context;

    if-eqz v0, :cond_1d

    const-string v1, "connectivity"

    .line 192
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 194
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 195
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 196
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    return v0

    :cond_1d
    const/4 v0, -0x1

    return v0
.end method

.method public isMobileConnected()Z
    .registers 6

    .line 304
    iget-object v0, p0, Lcom/chipsea/code/util/NetWorkUtil;->context:Landroid/content/Context;

    const-string v1, "connectivity"

    .line 305
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 306
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    .line 309
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    :try_start_13
    const-string v3, "getMobileDataEnabled"

    const/4 v4, 0x0

    .line 311
    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 313
    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_20} :catch_22

    move-object v2, v0

    goto :goto_26

    :catch_22
    move-exception v0

    .line 315
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 317
    :goto_26
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public isNetworkConnected()Z
    .registers 3

    .line 233
    iget-object v0, p0, Lcom/chipsea/code/util/NetWorkUtil;->context:Landroid/content/Context;

    if-eqz v0, :cond_17

    const-string v1, "connectivity"

    .line 235
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 237
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 239
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v0

    return v0

    :cond_17
    const/4 v0, 0x0

    return v0
.end method

.method public isWifiConnected()Z
    .registers 3

    .line 265
    iget-object v0, p0, Lcom/chipsea/code/util/NetWorkUtil;->context:Landroid/content/Context;

    if-eqz v0, :cond_18

    const-string v1, "connectivity"

    .line 267
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    const/4 v1, 0x1

    .line 269
    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 271
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v0

    return v0

    :cond_18
    const/4 v0, 0x0

    return v0
.end method

.method public setMobileDataStatus(Z)V
    .registers 9

    .line 122
    iget-object v0, p0, Lcom/chipsea/code/util/NetWorkUtil;->context:Landroid/content/Context;

    const-string v1, "connectivity"

    .line 123
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 136
    :try_start_a
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mService"

    .line 138
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 140
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 142
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 144
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v3, "setMobileDataEnabled"

    new-array v4, v2, [Ljava/lang/Class;

    .line 146
    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 149
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v2, v2, [Ljava/lang/Object;

    .line 151
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v2, v6

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4b
    .catch Ljava/lang/ClassNotFoundException; {:try_start_a .. :try_end_4b} :catch_6a
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_4b} :catch_65
    .catch Ljava/lang/SecurityException; {:try_start_a .. :try_end_4b} :catch_60
    .catch Ljava/lang/NoSuchMethodException; {:try_start_a .. :try_end_4b} :catch_5b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_4b} :catch_56
    .catch Ljava/lang/IllegalAccessException; {:try_start_a .. :try_end_4b} :catch_51
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_a .. :try_end_4b} :catch_4c

    goto :goto_6e

    :catch_4c
    move-exception p1

    .line 166
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_6e

    :catch_51
    move-exception p1

    .line 164
    invoke-virtual {p1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_6e

    :catch_56
    move-exception p1

    .line 162
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_6e

    :catch_5b
    move-exception p1

    .line 160
    invoke-virtual {p1}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    goto :goto_6e

    :catch_60
    move-exception p1

    .line 158
    invoke-virtual {p1}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_6e

    :catch_65
    move-exception p1

    .line 156
    invoke-virtual {p1}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    goto :goto_6e

    :catch_6a
    move-exception p1

    .line 154
    invoke-virtual {p1}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :goto_6e
    return-void
.end method

.method public setWifiStatus(Z)V
    .registers 4

    .line 57
    iget-object v0, p0, Lcom/chipsea/code/util/NetWorkUtil;->context:Landroid/content/Context;

    if-eqz v0, :cond_f

    const-string v1, "wifi"

    .line 59
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 60
    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    :cond_f
    return-void
.end method
