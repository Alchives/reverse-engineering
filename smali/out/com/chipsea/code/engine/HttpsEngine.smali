.class public Lcom/chipsea/code/engine/HttpsEngine;
.super Ljava/lang/Object;
.source "HttpsEngine.java"


# static fields
.field private static final CONNECT_TIMEOUT:I = 0x7530

.field private static final CONTENT_TYPE_FORM_DATA:Ljava/lang/String; = "multipart/form-data"

.field public static final CONTENT_TYPE_JSON:Ljava/lang/String; = "application/json"

.field private static final CRLF:Ljava/lang/String; = "\r\n"

.field private static final READ_TIMEOUT:I = 0x7530

.field private static final TAG:Ljava/lang/String; = "HttpsEngine"

.field public static final WEB_IP:Ljava/lang/String; = "https://api.chips-cloud.com/v3"

.field private static headInfo:Lcom/chipsea/mode/HeadInfo;

.field private static instance:Lcom/chipsea/code/engine/HttpsEngine;


# instance fields
.field private mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

.field private responseCode:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getHttpsConnection(Ljava/lang/String;Ljava/lang/String;)Ljavax/net/ssl/HttpsURLConnection;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/KeyManagementException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 401
    sget-object v0, Lcom/chipsea/code/engine/HttpsEngine;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Url: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HeadInfo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_32

    const-string v1, "null"

    goto :goto_38

    :cond_32
    sget-object v1, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    invoke-virtual {v1}, Lcom/chipsea/mode/HeadInfo;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_38
    invoke-static {v0, v1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 405
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljavax/net/ssl/HttpsURLConnection;

    const-string v0, "Accept-Encoding"

    const-string v1, "gzip"

    .line 406
    invoke-virtual {p1, v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Charset"

    const-string v1, "UTF-8"

    .line 407
    invoke-virtual {p1, v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Connection"

    const-string v1, "keep-alive"

    .line 408
    invoke-virtual {p1, v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "cs-app-id"

    const-string v1, "ebcad75de0d42a844d98a755644e30"

    .line 409
    invoke-virtual {p1, v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    sget-object v0, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    if-eqz v0, :cond_b0

    .line 411
    invoke-virtual {v0}, Lcom/chipsea/mode/HeadInfo;->getToken()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_77

    .line 412
    sget-object v0, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/HeadInfo;->getToken()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cs-token"

    invoke-virtual {p1, v1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    :cond_77
    sget-object v0, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/HeadInfo;->getToken_expirytime()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8a

    .line 415
    sget-object v0, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    .line 416
    invoke-virtual {v0}, Lcom/chipsea/mode/HeadInfo;->getToken_expirytime()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cs-token-expirytime"

    .line 415
    invoke-virtual {p1, v1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    :cond_8a
    sget-object v0, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/HeadInfo;->getDevice_id()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9d

    .line 419
    sget-object v0, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    .line 420
    invoke-virtual {v0}, Lcom/chipsea/mode/HeadInfo;->getDevice_id()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cs-device-id"

    .line 419
    invoke-virtual {p1, v1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    :cond_9d
    sget-object v0, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    invoke-virtual {v0}, Lcom/chipsea/mode/HeadInfo;->getUser_agent()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b0

    .line 423
    sget-object v0, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    .line 424
    invoke-virtual {v0}, Lcom/chipsea/mode/HeadInfo;->getUser_agent()Ljava/lang/String;

    move-result-object v0

    const-string v1, "user-agent"

    .line 423
    invoke-virtual {p1, v1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b0
    const/16 v0, 0x7530

    .line 427
    invoke-virtual {p1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    .line 428
    invoke-virtual {p1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 429
    invoke-virtual {p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 p2, 0x1

    .line 430
    invoke-virtual {p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setDoInput(Z)V

    const/4 p2, 0x0

    .line 431
    invoke-virtual {p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setUseCaches(Z)V

    return-object p1
.end method

.method public static getInstance()Lcom/chipsea/code/engine/HttpsEngine;
    .registers 1

    .line 74
    sget-object v0, Lcom/chipsea/code/engine/HttpsEngine;->instance:Lcom/chipsea/code/engine/HttpsEngine;

    if-nez v0, :cond_b

    .line 75
    new-instance v0, Lcom/chipsea/code/engine/HttpsEngine;

    invoke-direct {v0}, Lcom/chipsea/code/engine/HttpsEngine;-><init>()V

    sput-object v0, Lcom/chipsea/code/engine/HttpsEngine;->instance:Lcom/chipsea/code/engine/HttpsEngine;

    .line 77
    :cond_b
    sget-object v0, Lcom/chipsea/code/engine/HttpsEngine;->instance:Lcom/chipsea/code/engine/HttpsEngine;

    return-object v0
.end method

.method private static getScare(Ljava/lang/String;)I
    .registers 4

    const/4 v0, 0x0

    .line 302
    :try_start_1
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 305
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljavax/net/ssl/HttpsURLConnection;

    const/16 v1, 0x1770

    .line 307
    invoke-virtual {p0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    const/4 v1, 0x1

    .line 309
    invoke-virtual {p0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setDoInput(Z)V

    .line 311
    invoke-virtual {p0, v0}, Ljavax/net/ssl/HttpsURLConnection;->setUseCaches(Z)V

    .line 315
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    .line 317
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 318
    iput-boolean v1, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v1, 0x0

    .line 319
    invoke-static {p0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 320
    iget p0, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 321
    iget v1, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 323
    div-int/lit16 p0, p0, 0x1e0

    .line 324
    div-int/lit16 v1, v1, 0x320
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_2f} :catch_34

    if-le p0, v1, :cond_32

    goto :goto_33

    :cond_32
    move p0, v1

    :goto_33
    return p0

    :catch_34
    move-exception p0

    .line 329
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    return v0
.end method

.method public static getServiceEnveriment()Ljava/lang/String;
    .registers 1

    const-string v0, ""

    return-object v0
.end method

.method public static getServiceEnverimentFlag()I
    .registers 1

    const/4 v0, 0x0

    return v0
.end method

.method private onInputStream(Ljavax/net/ssl/HttpsURLConnection;)Lcom/chipsea/mode/json/JsonCommonInfo;
    .registers 10

    const/4 v0, 0x0

    .line 344
    :try_start_1
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_5} :catch_f1
    .catchall {:try_start_1 .. :try_end_5} :catchall_ee

    :try_start_5
    const-string v2, "Content-Encoding"

    .line 346
    invoke-virtual {p1, v2}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 347
    sget-object v3, Lcom/chipsea/code/engine/HttpsEngine;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Content-Encoding:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_33

    const-string v3, "gzip"

    .line 348
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 349
    new-instance v2, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v2, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v1, v2

    .line 351
    :cond_33
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_3d} :catch_eb
    .catchall {:try_start_5 .. :try_end_3d} :catchall_e9

    .line 353
    :try_start_3d
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    .line 354
    :goto_42
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4c

    .line 355
    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_42

    .line 357
    :cond_4c
    sget-object v4, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    if-nez v4, :cond_57

    .line 358
    new-instance v4, Lcom/chipsea/mode/HeadInfo;

    invoke-direct {v4}, Lcom/chipsea/mode/HeadInfo;-><init>()V

    sput-object v4, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    :cond_57
    const-string v4, "Cs-Token"

    .line 360
    invoke-virtual {p1, v4}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Cs-Token-Expirytime"

    .line 361
    invoke-virtual {p1, v5}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 362
    iget-object v5, p0, Lcom/chipsea/code/engine/HttpsEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    if-eqz v5, :cond_7a

    if-eqz v4, :cond_7a

    .line 363
    sget-object v5, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    invoke-virtual {v5, v4}, Lcom/chipsea/mode/HeadInfo;->setToken(Ljava/lang/String;)V

    .line 364
    sget-object v5, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    invoke-virtual {v5, p1}, Lcom/chipsea/mode/HeadInfo;->setToken_expirytime(Ljava/lang/String;)V

    .line 365
    iget-object v5, p0, Lcom/chipsea/code/engine/HttpsEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    sget-object v6, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    invoke-virtual {v5, v6}, Lcom/chipsea/code/util/PrefsUtil;->setHeadInfo(Lcom/chipsea/mode/HeadInfo;)V

    .line 367
    :cond_7a
    sget-object v5, Lcom/chipsea/code/engine/HttpsEngine;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Token: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Token-Expirytime: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 370
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 371
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "recive: "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    new-instance p1, Lcom/google/gson/Gson;

    invoke-direct {p1}, Lcom/google/gson/Gson;-><init>()V

    .line 373
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    const-class v4, Lcom/chipsea/mode/json/JsonCommonInfo;

    .line 372
    invoke-virtual {p1, v3, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chipsea/mode/json/JsonCommonInfo;
    :try_end_d9
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_d9} :catch_e7
    .catchall {:try_start_3d .. :try_end_d9} :catchall_109

    .line 380
    :try_start_d9
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    if-eqz v1, :cond_e6

    .line 383
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_e1
    .catch Ljava/io/IOException; {:try_start_d9 .. :try_end_e1} :catch_e2

    goto :goto_e6

    :catch_e2
    move-exception v0

    .line 386
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_e6
    :goto_e6
    return-object p1

    :catch_e7
    move-exception p1

    goto :goto_f4

    :catchall_e9
    move-exception p1

    goto :goto_10b

    :catch_eb
    move-exception p1

    move-object v2, v0

    goto :goto_f4

    :catchall_ee
    move-exception p1

    move-object v1, v0

    goto :goto_10b

    :catch_f1
    move-exception p1

    move-object v1, v0

    move-object v2, v1

    .line 376
    :goto_f4
    :try_start_f4
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_f7
    .catchall {:try_start_f4 .. :try_end_f7} :catchall_109

    if-eqz v2, :cond_ff

    .line 380
    :try_start_f9
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    goto :goto_ff

    :catch_fd
    move-exception p1

    goto :goto_105

    :cond_ff
    :goto_ff
    if-eqz v1, :cond_108

    .line 383
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_104
    .catch Ljava/io/IOException; {:try_start_f9 .. :try_end_104} :catch_fd

    goto :goto_108

    .line 386
    :goto_105
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_108
    :goto_108
    return-object v0

    :catchall_109
    move-exception p1

    move-object v0, v2

    :goto_10b
    if-eqz v0, :cond_113

    .line 380
    :try_start_10d
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    goto :goto_113

    :catch_111
    move-exception v0

    goto :goto_119

    :cond_113
    :goto_113
    if-eqz v1, :cond_11c

    .line 383
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_118
    .catch Ljava/io/IOException; {:try_start_10d .. :try_end_118} :catch_111

    goto :goto_11c

    .line 386
    :goto_119
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 387
    :cond_11c
    :goto_11c
    throw p1
.end method


# virtual methods
.method public formHandle(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Lcom/chipsea/mode/json/JsonCommonInfo;
    .registers 12

    const-string v0, "--"

    const-string v1, "\r\n"

    const/4 v2, 0x0

    .line 105
    :try_start_5
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    .line 106
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://api.chips-cloud.com/v3"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v4, "POST"

    invoke-direct {p0, p1, v4}, Lcom/chipsea/code/engine/HttpsEngine;->getHttpsConnection(Ljava/lang/String;Ljava/lang/String;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object p1
    :try_end_26
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_26} :catch_17e
    .catch Ljava/security/KeyManagementException; {:try_start_5 .. :try_end_26} :catch_167
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_26} :catch_150
    .catchall {:try_start_5 .. :try_end_26} :catchall_14c

    const/4 v4, 0x1

    .line 107
    :try_start_27
    invoke-virtual {p1, v4}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    const-string v4, "Content-Type"

    .line 108
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "multipart/form-data; boundary="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v4, v5}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    new-instance v4, Ljava/io/DataOutputStream;

    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_4b
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_27 .. :try_end_4b} :catch_149
    .catch Ljava/security/KeyManagementException; {:try_start_27 .. :try_end_4b} :catch_146
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_4b} :catch_143
    .catchall {:try_start_27 .. :try_end_4b} :catchall_13f

    .line 111
    :try_start_4b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 112
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Content-Disposition: form-data; name=\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v5, "\"; filename=\""

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 113
    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v5, "\""

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 112
    invoke-virtual {v4, p2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 115
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Content-Type: "

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 116
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, p3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_b4
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_4b .. :try_end_b4} :catch_13c
    .catch Ljava/security/KeyManagementException; {:try_start_4b .. :try_end_b4} :catch_139
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_b4} :catch_136
    .catchall {:try_start_4b .. :try_end_b4} :catchall_132

    const/16 p3, 0x400

    :try_start_b6
    new-array p3, p3, [B

    .line 119
    :goto_b8
    invoke-virtual {p2, p3}, Ljava/io/InputStream;->read([B)I

    move-result p4

    const/4 v5, -0x1

    if-eq p4, v5, :cond_c4

    const/4 v5, 0x0

    .line 120
    invoke-virtual {v4, p3, v5, p4}, Ljava/io/DataOutputStream;->write([BII)V

    goto :goto_b8

    .line 122
    :cond_c4
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 123
    invoke-virtual {v4, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 124
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v4, p3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 125
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->flush()V

    .line 126
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result p3

    .line 127
    sget-object p4, Lcom/chipsea/code/engine/HttpsEngine;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "response code:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p4, v0}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p4, 0xc8

    if-ne p3, p4, :cond_11e

    .line 129
    invoke-direct {p0, p1}, Lcom/chipsea/code/engine/HttpsEngine;->onInputStream(Ljavax/net/ssl/HttpsURLConnection;)Lcom/chipsea/mode/json/JsonCommonInfo;

    move-result-object p3
    :try_end_10d
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_b6 .. :try_end_10d} :catch_12f
    .catch Ljava/security/KeyManagementException; {:try_start_b6 .. :try_end_10d} :catch_12d
    .catch Ljava/lang/Exception; {:try_start_b6 .. :try_end_10d} :catch_12b
    .catchall {:try_start_b6 .. :try_end_10d} :catchall_19c

    .line 140
    :try_start_10d
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V

    .line 143
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    if-eqz p1, :cond_11d

    .line 146
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_118
    .catch Ljava/io/IOException; {:try_start_10d .. :try_end_118} :catch_119

    goto :goto_11d

    :catch_119
    move-exception p1

    .line 149
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_11d
    :goto_11d
    return-object p3

    .line 140
    :cond_11e
    :try_start_11e
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V

    .line 143
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    if-eqz p1, :cond_19b

    .line 146
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_129
    .catch Ljava/io/IOException; {:try_start_11e .. :try_end_129} :catch_18b

    goto/16 :goto_19b

    :catch_12b
    move-exception p3

    goto :goto_154

    :catch_12d
    move-exception p3

    goto :goto_16b

    :catch_12f
    move-exception p3

    goto/16 :goto_182

    :catchall_132
    move-exception p3

    move-object p2, v2

    goto/16 :goto_19d

    :catch_136
    move-exception p3

    move-object p2, v2

    goto :goto_154

    :catch_139
    move-exception p3

    move-object p2, v2

    goto :goto_16b

    :catch_13c
    move-exception p3

    move-object p2, v2

    goto :goto_182

    :catchall_13f
    move-exception p3

    move-object p2, v2

    goto/16 :goto_19e

    :catch_143
    move-exception p3

    move-object p2, v2

    goto :goto_153

    :catch_146
    move-exception p3

    move-object p2, v2

    goto :goto_16a

    :catch_149
    move-exception p3

    move-object p2, v2

    goto :goto_181

    :catchall_14c
    move-exception p3

    move-object p1, v2

    move-object p2, p1

    goto :goto_19e

    :catch_150
    move-exception p3

    move-object p1, v2

    move-object p2, p1

    :goto_153
    move-object v4, p2

    .line 136
    :goto_154
    :try_start_154
    invoke-virtual {p3}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_157
    .catchall {:try_start_154 .. :try_end_157} :catchall_19c

    if-eqz v4, :cond_15c

    .line 140
    :try_start_159
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V

    :cond_15c
    if-eqz p2, :cond_161

    .line 143
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    :cond_161
    if-eqz p1, :cond_19b

    .line 146
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_166
    .catch Ljava/io/IOException; {:try_start_159 .. :try_end_166} :catch_18b

    goto :goto_19b

    :catch_167
    move-exception p3

    move-object p1, v2

    move-object p2, p1

    :goto_16a
    move-object v4, p2

    .line 134
    :goto_16b
    :try_start_16b
    invoke-virtual {p3}, Ljava/security/KeyManagementException;->printStackTrace()V
    :try_end_16e
    .catchall {:try_start_16b .. :try_end_16e} :catchall_19c

    if-eqz v4, :cond_173

    .line 140
    :try_start_170
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V

    :cond_173
    if-eqz p2, :cond_178

    .line 143
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    :cond_178
    if-eqz p1, :cond_19b

    .line 146
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_17d
    .catch Ljava/io/IOException; {:try_start_170 .. :try_end_17d} :catch_18b

    goto :goto_19b

    :catch_17e
    move-exception p3

    move-object p1, v2

    move-object p2, p1

    :goto_181
    move-object v4, p2

    .line 132
    :goto_182
    :try_start_182
    invoke-virtual {p3}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V
    :try_end_185
    .catchall {:try_start_182 .. :try_end_185} :catchall_19c

    if-eqz v4, :cond_18d

    .line 140
    :try_start_187
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V

    goto :goto_18d

    :catch_18b
    move-exception p1

    goto :goto_198

    :cond_18d
    :goto_18d
    if-eqz p2, :cond_192

    .line 143
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    :cond_192
    if-eqz p1, :cond_19b

    .line 146
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_197
    .catch Ljava/io/IOException; {:try_start_187 .. :try_end_197} :catch_18b

    goto :goto_19b

    .line 149
    :goto_198
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_19b
    :goto_19b
    return-object v2

    :catchall_19c
    move-exception p3

    :goto_19d
    move-object v2, v4

    :goto_19e
    if-eqz v2, :cond_1a6

    .line 140
    :try_start_1a0
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V

    goto :goto_1a6

    :catch_1a4
    move-exception p1

    goto :goto_1b1

    :cond_1a6
    :goto_1a6
    if-eqz p2, :cond_1ab

    .line 143
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    :cond_1ab
    if-eqz p1, :cond_1b4

    .line 146
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_1b0
    .catch Ljava/io/IOException; {:try_start_1a0 .. :try_end_1b0} :catch_1a4

    goto :goto_1b4

    .line 149
    :goto_1b1
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 150
    :cond_1b4
    :goto_1b4
    throw p3
.end method

.method public getBitmap(Ljava/lang/String;Z)Landroid/graphics/Bitmap;
    .registers 8

    const-string v0, "https://api.chips-cloud.com/v3"

    .line 248
    sget-object v1, Lcom/chipsea/code/engine/HttpsEngine;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GetHttpBitmap URL: https://api.chips-cloud.com/v3"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 253
    :try_start_1b
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 256
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljavax/net/ssl/HttpsURLConnection;

    const/16 v3, 0x1770

    .line 258
    invoke-virtual {v2, v3}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    const/4 v3, 0x1

    .line 260
    invoke-virtual {v2, v3}, Ljavax/net/ssl/HttpsURLConnection;->setDoInput(Z)V

    const/4 v3, 0x0

    .line 262
    invoke-virtual {v2, v3}, Ljavax/net/ssl/HttpsURLConnection;->setUseCaches(Z)V

    .line 263
    invoke-virtual {v2}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v4

    iput v4, p0, Lcom/chipsea/code/engine/HttpsEngine;->responseCode:I

    .line 265
    invoke-virtual {v2}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    if-eqz p2, :cond_77

    .line 269
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 270
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chipsea/code/engine/HttpsEngine;->getScare(Ljava/lang/String;)I

    move-result p1

    .line 271
    iput p1, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 272
    sget-object p1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object p1, p2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 273
    iput-boolean v3, p2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 274
    invoke-static {v2, v1, p2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_7b

    .line 276
    :cond_77
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 279
    :goto_7b
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_7e} :catch_7f

    return-object p1

    :catch_7f
    move-exception p1

    .line 282
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v1
.end method

.method public getHandle(Ljava/lang/String;Ljava/lang/String;)Lcom/chipsea/mode/json/JsonCommonInfo;
    .registers 7

    const/4 v0, 0x0

    .line 214
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://api.chips-cloud.com/v3"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lcom/chipsea/code/engine/HttpsEngine;->getHttpsConnection(Ljava/lang/String;Ljava/lang/String;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object p2
    :try_end_18
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_18} :catch_89
    .catch Ljava/security/KeyManagementException; {:try_start_1 .. :try_end_18} :catch_81
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_18} :catch_79
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_18} :catch_71
    .catchall {:try_start_1 .. :try_end_18} :catchall_6f

    .line 215
    :try_start_18
    sget-object v1, Lcom/chipsea/code/engine/HttpsEngine;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "WEB_IP: https://api.chips-cloud.com/v3"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_30
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_18 .. :try_end_30} :catch_6d
    .catch Ljava/security/KeyManagementException; {:try_start_18 .. :try_end_30} :catch_6b
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_30} :catch_69
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_30} :catch_67
    .catchall {:try_start_18 .. :try_end_30} :catchall_94

    if-nez p2, :cond_38

    if-eqz p2, :cond_37

    .line 234
    invoke-virtual {p2}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_37
    return-object v0

    .line 219
    :cond_38
    :try_start_38
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ResponseCode: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    invoke-virtual {p2}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result p1

    const/16 v1, 0xc8

    if-ne p1, v1, :cond_64

    .line 222
    invoke-direct {p0, p2}, Lcom/chipsea/code/engine/HttpsEngine;->onInputStream(Ljavax/net/ssl/HttpsURLConnection;)Lcom/chipsea/mode/json/JsonCommonInfo;

    move-result-object p1
    :try_end_5e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_38 .. :try_end_5e} :catch_6d
    .catch Ljava/security/KeyManagementException; {:try_start_38 .. :try_end_5e} :catch_6b
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_5e} :catch_69
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_5e} :catch_67
    .catchall {:try_start_38 .. :try_end_5e} :catchall_94

    if-eqz p2, :cond_63

    .line 234
    invoke-virtual {p2}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_63
    return-object p1

    :cond_64
    if-eqz p2, :cond_93

    goto :goto_90

    :catch_67
    move-exception p1

    goto :goto_73

    :catch_69
    move-exception p1

    goto :goto_7b

    :catch_6b
    move-exception p1

    goto :goto_83

    :catch_6d
    move-exception p1

    goto :goto_8b

    :catchall_6f
    move-exception p1

    goto :goto_96

    :catch_71
    move-exception p1

    move-object p2, v0

    .line 231
    :goto_73
    :try_start_73
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    if-eqz p2, :cond_93

    goto :goto_90

    :catch_79
    move-exception p1

    move-object p2, v0

    .line 229
    :goto_7b
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    if-eqz p2, :cond_93

    goto :goto_90

    :catch_81
    move-exception p1

    move-object p2, v0

    .line 227
    :goto_83
    invoke-virtual {p1}, Ljava/security/KeyManagementException;->printStackTrace()V

    if-eqz p2, :cond_93

    goto :goto_90

    :catch_89
    move-exception p1

    move-object p2, v0

    .line 225
    :goto_8b
    invoke-virtual {p1}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V
    :try_end_8e
    .catchall {:try_start_73 .. :try_end_8e} :catchall_94

    if-eqz p2, :cond_93

    .line 234
    :goto_90
    invoke-virtual {p2}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_93
    return-object v0

    :catchall_94
    move-exception p1

    move-object v0, p2

    :goto_96
    if-eqz v0, :cond_9b

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_9b
    throw p1
.end method

.method public getResponseCode()I
    .registers 2

    .line 289
    iget v0, p0, Lcom/chipsea/code/engine/HttpsEngine;->responseCode:I

    return v0
.end method

.method public iniHead(Landroid/content/Context;)Lcom/chipsea/code/engine/HttpsEngine;
    .registers 4

    .line 87
    invoke-static {p1}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chipsea/code/util/PrefsUtil;->getHeadInfo()Lcom/chipsea/mode/HeadInfo;

    move-result-object v0

    sput-object v0, Lcom/chipsea/code/engine/HttpsEngine;->headInfo:Lcom/chipsea/mode/HeadInfo;

    .line 89
    :try_start_a
    invoke-static {p1}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chipsea/code/util/PrefsUtil;->getUser_agent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chipsea/mode/HeadInfo;->setUser_agent(Ljava/lang/String;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception v0

    .line 91
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 93
    :goto_1a
    invoke-static {p1}, Lcom/chipsea/code/util/PrefsUtil;->getInstance(Landroid/content/Context;)Lcom/chipsea/code/util/PrefsUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/chipsea/code/engine/HttpsEngine;->mPrefsUtil:Lcom/chipsea/code/util/PrefsUtil;

    .line 94
    sget-object p1, Lcom/chipsea/code/engine/HttpsEngine;->instance:Lcom/chipsea/code/engine/HttpsEngine;

    return-object p1
.end method

.method public postHandle(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Lcom/chipsea/mode/json/JsonCommonInfo;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/chipsea/mode/json/JsonCommonInfo;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 163
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://api.chips-cloud.com/v3"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p3}, Lcom/chipsea/code/engine/HttpsEngine;->getHttpsConnection(Ljava/lang/String;Ljava/lang/String;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object p3
    :try_end_18
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_18} :catch_10e
    .catch Ljava/security/KeyManagementException; {:try_start_1 .. :try_end_18} :catch_fd
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_18} :catch_ec
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_18} :catch_db
    .catchall {:try_start_1 .. :try_end_18} :catchall_d8

    .line 164
    :try_start_18
    sget-object v1, Lcom/chipsea/code/engine/HttpsEngine;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "WEB_IP: https://api.chips-cloud.com/v3"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_30
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_18 .. :try_end_30} :catch_d5
    .catch Ljava/security/KeyManagementException; {:try_start_18 .. :try_end_30} :catch_d2
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_30} :catch_cf
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_30} :catch_cc
    .catchall {:try_start_18 .. :try_end_30} :catchall_c9

    if-nez p3, :cond_3d

    if-eqz p3, :cond_3c

    .line 198
    :try_start_34
    invoke-virtual {p3}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_37} :catch_38

    goto :goto_3c

    :catch_38
    move-exception p1

    .line 201
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_3c
    :goto_3c
    return-object v0

    :cond_3d
    const/4 p1, 0x1

    .line 169
    :try_start_3e
    invoke-virtual {p3, p1}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    const-string p1, "Content-Type"

    const-string v2, "application/json"

    .line 170
    invoke-virtual {p3, p1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    new-instance p1, Lcom/chipsea/code/engine/HttpsEngine$1;

    invoke-direct {p1, p0}, Lcom/chipsea/code/engine/HttpsEngine$1;-><init>(Lcom/chipsea/code/engine/HttpsEngine;)V

    .line 172
    invoke-virtual {p1}, Lcom/chipsea/code/engine/HttpsEngine$1;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    .line 173
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    .line 174
    invoke-virtual {v2, p2, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;Ljava/lang/reflect/Type;)Ljava/lang/String;

    move-result-object p1

    .line 175
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DATA: "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    new-instance p2, Ljava/io/BufferedOutputStream;

    invoke-virtual {p3}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {p2, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_79
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3e .. :try_end_79} :catch_d5
    .catch Ljava/security/KeyManagementException; {:try_start_3e .. :try_end_79} :catch_d2
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_79} :catch_cf
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_79} :catch_cc
    .catchall {:try_start_3e .. :try_end_79} :catchall_c9

    .line 177
    :try_start_79
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 178
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 179
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ResponseCode: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/chipsea/code/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    invoke-virtual {p3}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result p1

    const/16 v1, 0xc8

    if-ne p1, v1, :cond_b7

    .line 182
    invoke-direct {p0, p3}, Lcom/chipsea/code/engine/HttpsEngine;->onInputStream(Ljavax/net/ssl/HttpsURLConnection;)Lcom/chipsea/mode/json/JsonCommonInfo;

    move-result-object p1
    :try_end_a9
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_79 .. :try_end_a9} :catch_c7
    .catch Ljava/security/KeyManagementException; {:try_start_79 .. :try_end_a9} :catch_c5
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_a9} :catch_c3
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_a9} :catch_c1
    .catchall {:try_start_79 .. :try_end_a9} :catchall_126

    .line 195
    :try_start_a9
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    if-eqz p3, :cond_b6

    .line 198
    invoke-virtual {p3}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_a9 .. :try_end_b1} :catch_b2

    goto :goto_b6

    :catch_b2
    move-exception p2

    .line 201
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :cond_b6
    :goto_b6
    return-object p1

    .line 195
    :cond_b7
    :try_start_b7
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    if-eqz p3, :cond_125

    .line 198
    invoke-virtual {p3}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_bf
    .catch Ljava/io/IOException; {:try_start_b7 .. :try_end_bf} :catch_11a

    goto/16 :goto_125

    :catch_c1
    move-exception p1

    goto :goto_de

    :catch_c3
    move-exception p1

    goto :goto_ef

    :catch_c5
    move-exception p1

    goto :goto_100

    :catch_c7
    move-exception p1

    goto :goto_111

    :catchall_c9
    move-exception p1

    goto/16 :goto_128

    :catch_cc
    move-exception p1

    move-object p2, v0

    goto :goto_de

    :catch_cf
    move-exception p1

    move-object p2, v0

    goto :goto_ef

    :catch_d2
    move-exception p1

    move-object p2, v0

    goto :goto_100

    :catch_d5
    move-exception p1

    move-object p2, v0

    goto :goto_111

    :catchall_d8
    move-exception p1

    move-object p3, v0

    goto :goto_128

    :catch_db
    move-exception p1

    move-object p2, v0

    move-object p3, p2

    .line 191
    :goto_de
    :try_start_de
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_e1
    .catchall {:try_start_de .. :try_end_e1} :catchall_126

    if-eqz p2, :cond_e6

    .line 195
    :try_start_e3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    :cond_e6
    if-eqz p3, :cond_125

    .line 198
    invoke-virtual {p3}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_eb
    .catch Ljava/io/IOException; {:try_start_e3 .. :try_end_eb} :catch_11a

    goto :goto_125

    :catch_ec
    move-exception p1

    move-object p2, v0

    move-object p3, p2

    .line 189
    :goto_ef
    :try_start_ef
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_f2
    .catchall {:try_start_ef .. :try_end_f2} :catchall_126

    if-eqz p2, :cond_f7

    .line 195
    :try_start_f4
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    :cond_f7
    if-eqz p3, :cond_125

    .line 198
    invoke-virtual {p3}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_fc
    .catch Ljava/io/IOException; {:try_start_f4 .. :try_end_fc} :catch_11a

    goto :goto_125

    :catch_fd
    move-exception p1

    move-object p2, v0

    move-object p3, p2

    .line 187
    :goto_100
    :try_start_100
    invoke-virtual {p1}, Ljava/security/KeyManagementException;->printStackTrace()V
    :try_end_103
    .catchall {:try_start_100 .. :try_end_103} :catchall_126

    if-eqz p2, :cond_108

    .line 195
    :try_start_105
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    :cond_108
    if-eqz p3, :cond_125

    .line 198
    invoke-virtual {p3}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_10d
    .catch Ljava/io/IOException; {:try_start_105 .. :try_end_10d} :catch_11a

    goto :goto_125

    :catch_10e
    move-exception p1

    move-object p2, v0

    move-object p3, p2

    .line 185
    :goto_111
    :try_start_111
    invoke-virtual {p1}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V
    :try_end_114
    .catchall {:try_start_111 .. :try_end_114} :catchall_126

    if-eqz p2, :cond_11c

    .line 195
    :try_start_116
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    goto :goto_11c

    :catch_11a
    move-exception p1

    goto :goto_122

    :cond_11c
    :goto_11c
    if-eqz p3, :cond_125

    .line 198
    invoke-virtual {p3}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_121
    .catch Ljava/io/IOException; {:try_start_116 .. :try_end_121} :catch_11a

    goto :goto_125

    .line 201
    :goto_122
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_125
    :goto_125
    return-object v0

    :catchall_126
    move-exception p1

    move-object v0, p2

    :goto_128
    if-eqz v0, :cond_130

    .line 195
    :try_start_12a
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    goto :goto_130

    :catch_12e
    move-exception p2

    goto :goto_136

    :cond_130
    :goto_130
    if-eqz p3, :cond_139

    .line 198
    invoke-virtual {p3}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_135
    .catch Ljava/io/IOException; {:try_start_12a .. :try_end_135} :catch_12e

    goto :goto_139

    .line 201
    :goto_136
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 202
    :cond_139
    :goto_139
    throw p1
.end method
