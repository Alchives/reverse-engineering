.class public final Lcom/google/android/gms/internal/zzbeu;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/zzbeb;


# static fields
.field private static final UTF_8:Ljava/nio/charset/Charset;

.field private static final zzfkh:Lcom/google/android/gms/internal/zzcup;

.field private static zzfki:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/zzcui<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static zzfkj:Ljava/lang/Boolean;

.field private static zzfkk:Ljava/lang/Long;


# instance fields
.field private final zzair:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzbeu;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v0, Lcom/google/android/gms/internal/zzcup;

    const-string v1, "com.google.android.gms.clearcut.public"

    invoke-static {v1}, Lcom/google/android/gms/internal/zzcue;->zzks(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/zzcup;-><init>(Landroid/net/Uri;)V

    const-string v1, "gms:playlog:service:sampling_"

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/zzcup;->zzku(Ljava/lang/String;)Lcom/google/android/gms/internal/zzcup;

    move-result-object v0

    const-string v1, "LogSampling__"

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/zzcup;->zzkv(Ljava/lang/String;)Lcom/google/android/gms/internal/zzcup;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzbeu;->zzfkh:Lcom/google/android/gms/internal/zzcup;

    const/4 v0, 0x0

    sput-object v0, Lcom/google/android/gms/internal/zzbeu;->zzfki:Ljava/util/Map;

    sput-object v0, Lcom/google/android/gms/internal/zzbeu;->zzfkj:Ljava/lang/Boolean;

    sput-object v0, Lcom/google/android/gms/internal/zzbeu;->zzfkk:Ljava/lang/Long;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/zzbeu;->zzair:Landroid/content/Context;

    sget-object v0, Lcom/google/android/gms/internal/zzbeu;->zzfki:Ljava/util/Map;

    if-nez v0, :cond_10

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/zzbeu;->zzfki:Ljava/util/Map;

    :cond_10
    if-eqz p1, :cond_15

    invoke-static {p1}, Lcom/google/android/gms/internal/zzcui;->zzdz(Landroid/content/Context;)V

    :cond_15
    return-void
.end method

.method private static zzcb(Landroid/content/Context;)Z
    .registers 2

    sget-object v0, Lcom/google/android/gms/internal/zzbeu;->zzfkj:Ljava/lang/Boolean;

    if-nez v0, :cond_19

    invoke-static {p0}, Lcom/google/android/gms/internal/zzbhf;->zzdb(Landroid/content/Context;)Lcom/google/android/gms/internal/zzbhe;

    move-result-object p0

    const-string v0, "com.google.android.providers.gsf.permission.READ_GSERVICES"

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/zzbhe;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lcom/google/android/gms/internal/zzbeu;->zzfkj:Ljava/lang/Boolean;

    :cond_19
    sget-object p0, Lcom/google/android/gms/internal/zzbeu;->zzfkj:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static zzfw(Ljava/lang/String;)Lcom/google/android/gms/internal/zzbev;
    .registers 10

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    const/16 v1, 0x2c

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_16

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    move-object v4, v2

    move v2, v1

    goto :goto_19

    :cond_16
    const-string v1, ""

    move-object v4, v1

    :goto_19
    const/16 v1, 0x2f

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    const-string v3, "LogSamplerImpl"

    if-gtz v1, :cond_3d

    const-string v1, "Failed to parse the rule: "

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_34

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_39

    :cond_34
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_39
    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_3d
    :try_start_3d
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7
    :try_end_4f
    .catch Ljava/lang/NumberFormatException; {:try_start_3d .. :try_end_4f} :catch_84

    const-wide/16 v1, 0x0

    cmp-long p0, v5, v1

    if-ltz p0, :cond_61

    cmp-long p0, v7, v1

    if-gez p0, :cond_5a

    goto :goto_61

    :cond_5a
    new-instance p0, Lcom/google/android/gms/internal/zzbev;

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/google/android/gms/internal/zzbev;-><init>(Ljava/lang/String;JJ)V

    return-object p0

    :cond_61
    :goto_61
    const/16 p0, 0x48

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p0, "negative values not supported: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :catch_84
    move-exception v1

    const-string v2, "parseLong() failed while parsing: "

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_96

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_9b

    :cond_96
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_9b
    invoke-static {v3, p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method


# virtual methods
.method public final zzg(Ljava/lang/String;I)Z
    .registers 16

    const/4 v0, 0x0

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_12

    :cond_a
    if-ltz p2, :cond_11

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_12

    :cond_11
    move-object p1, v0

    :goto_12
    const/4 p2, 0x1

    if-nez p1, :cond_16

    return p2

    :cond_16
    iget-object v1, p0, Lcom/google/android/gms/internal/zzbeu;->zzair:Landroid/content/Context;

    if-eqz v1, :cond_3d

    invoke-static {v1}, Lcom/google/android/gms/internal/zzbeu;->zzcb(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_21

    goto :goto_3d

    :cond_21
    sget-object v1, Lcom/google/android/gms/internal/zzbeu;->zzfki:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/zzcui;

    if-nez v1, :cond_36

    sget-object v1, Lcom/google/android/gms/internal/zzbeu;->zzfkh:Lcom/google/android/gms/internal/zzcup;

    invoke-virtual {v1, p1, v0}, Lcom/google/android/gms/internal/zzcup;->zzaw(Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/internal/zzcui;

    move-result-object v1

    sget-object v0, Lcom/google/android/gms/internal/zzbeu;->zzfki:Ljava/util/Map;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_36
    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzcui;->get()Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    :cond_3d
    :goto_3d
    invoke-static {v0}, Lcom/google/android/gms/internal/zzbeu;->zzfw(Ljava/lang/String;)Lcom/google/android/gms/internal/zzbev;

    move-result-object p1

    if-nez p1, :cond_44

    return p2

    :cond_44
    iget-object v0, p1, Lcom/google/android/gms/internal/zzbev;->zzfkl:Ljava/lang/String;

    iget-object v1, p0, Lcom/google/android/gms/internal/zzbeu;->zzair:Landroid/content/Context;

    sget-object v2, Lcom/google/android/gms/internal/zzbeu;->zzfkk:Ljava/lang/Long;

    const-wide/16 v3, 0x0

    if-nez v2, :cond_6e

    if-eqz v1, :cond_6c

    invoke-static {v1}, Lcom/google/android/gms/internal/zzbeu;->zzcb(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_65

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "android_id"

    invoke-static {v1, v2, v3, v4}, Lcom/google/android/gms/internal/zzdmf;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    goto :goto_69

    :cond_65
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_69
    sput-object v1, Lcom/google/android/gms/internal/zzbeu;->zzfkk:Ljava/lang/Long;

    goto :goto_6e

    :cond_6c
    move-wide v1, v3

    goto :goto_74

    :cond_6e
    :goto_6e
    sget-object v1, Lcom/google/android/gms/internal/zzbeu;->zzfkk:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    :goto_74
    const/16 v5, 0x8

    if-eqz v0, :cond_9a

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_7f

    goto :goto_9a

    :cond_7f
    sget-object v6, Lcom/google/android/gms/internal/zzbeu;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v6, v0

    add-int/2addr v6, v5

    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/zzbep;->zzj([B)J

    move-result-wide v0

    goto :goto_aa

    :cond_9a
    :goto_9a
    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/zzbep;->zzj([B)J

    move-result-wide v0

    :goto_aa
    iget-wide v5, p1, Lcom/google/android/gms/internal/zzbev;->zzfkm:J

    iget-wide v7, p1, Lcom/google/android/gms/internal/zzbev;->zzfkn:J

    cmp-long p1, v5, v3

    if-ltz p1, :cond_d4

    cmp-long p1, v7, v3

    if-ltz p1, :cond_d4

    if-lez p1, :cond_d2

    cmp-long p1, v0, v3

    if-ltz p1, :cond_be

    rem-long/2addr v0, v7

    goto :goto_cd

    :cond_be
    const-wide v2, 0x7fffffffffffffffL

    rem-long v9, v2, v7

    const-wide/16 v11, 0x1

    add-long/2addr v9, v11

    and-long/2addr v0, v2

    rem-long/2addr v0, v7

    add-long/2addr v9, v0

    rem-long v0, v9, v7

    :goto_cd
    cmp-long p1, v0, v5

    if-gez p1, :cond_d2

    return p2

    :cond_d2
    const/4 p1, 0x0

    return p1

    :cond_d4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const/16 p2, 0x48

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p2, "negative values not supported: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
