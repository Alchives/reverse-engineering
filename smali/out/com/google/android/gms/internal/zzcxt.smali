.class public final Lcom/google/android/gms/internal/zzcxt;
.super Ljava/lang/Object;


# static fields
.field private static DEBUG:Z = false

.field private static TAG:Ljava/lang/String; = "WakeLock"

.field private static zzkcd:Ljava/lang/String; = "*gcore*:"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final zzgdn:Ljava/lang/String;

.field private final zzgdp:Ljava/lang/String;

.field private final zzkce:Landroid/os/PowerManager$WakeLock;

.field private zzkcf:Landroid/os/WorkSource;

.field private final zzkcg:I

.field private final zzkch:Ljava/lang/String;

.field private zzkci:Z

.field private final zzkcj:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private zzkck:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;)V
    .registers 10

    if-nez p1, :cond_4

    const/4 p2, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    :goto_8
    move-object v5, p2

    const/4 v2, 0x1

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/zzcxt;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    const/4 v2, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/internal/zzcxt;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p4, 0x1

    iput-boolean p4, p0, Lcom/google/android/gms/internal/zzcxt;->zzkci:Z

    new-instance p4, Ljava/util/HashMap;

    invoke-direct {p4}, Ljava/util/HashMap;-><init>()V

    iput-object p4, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcj:Ljava/util/Map;

    const-string p4, "Wake lock name can NOT be empty"

    invoke-static {p3, p4}, Lcom/google/android/gms/common/internal/zzbq;->zzh(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    iput p2, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcg:I

    const/4 p4, 0x0

    iput-object p4, p0, Lcom/google/android/gms/internal/zzcxt;->zzkch:Ljava/lang/String;

    iput-object p4, p0, Lcom/google/android/gms/internal/zzcxt;->zzgdp:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p4

    iput-object p4, p0, Lcom/google/android/gms/internal/zzcxt;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p6

    const-string v0, "com.google.android.gms"

    invoke-virtual {v0, p6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p6

    if-nez p6, :cond_49

    sget-object p6, Lcom/google/android/gms/internal/zzcxt;->zzkcd:Ljava/lang/String;

    invoke-static {p6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p6

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_40

    invoke-virtual {p6, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p6

    goto :goto_46

    :cond_40
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p6}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object p6, v0

    :goto_46
    iput-object p6, p0, Lcom/google/android/gms/internal/zzcxt;->zzgdn:Ljava/lang/String;

    goto :goto_4b

    :cond_49
    iput-object p3, p0, Lcom/google/android/gms/internal/zzcxt;->zzgdn:Ljava/lang/String;

    :goto_4b
    const-string p6, "power"

    invoke-virtual {p1, p6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Landroid/os/PowerManager;

    invoke-virtual {p6, p2, p3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/gms/internal/zzcxt;->zzkce:Landroid/os/PowerManager$WakeLock;

    invoke-static {p4}, Lcom/google/android/gms/common/util/zzy;->zzcy(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_91

    invoke-static {p5}, Lcom/google/android/gms/common/util/zzu;->zzgs(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_69

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p5

    :cond_69
    invoke-static {p1, p5}, Lcom/google/android/gms/common/util/zzy;->zzaa(Landroid/content/Context;Ljava/lang/String;)Landroid/os/WorkSource;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcf:Landroid/os/WorkSource;

    if-eqz p1, :cond_91

    invoke-static {p4}, Lcom/google/android/gms/common/util/zzy;->zzcy(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_91

    iget-object p3, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcf:Landroid/os/WorkSource;

    if-eqz p3, :cond_7f

    invoke-virtual {p3, p1}, Landroid/os/WorkSource;->add(Landroid/os/WorkSource;)Z

    goto :goto_81

    :cond_7f
    iput-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcf:Landroid/os/WorkSource;

    :goto_81
    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcf:Landroid/os/WorkSource;

    :try_start_83
    invoke-virtual {p2, p1}, Landroid/os/PowerManager$WakeLock;->setWorkSource(Landroid/os/WorkSource;)V
    :try_end_86
    .catch Ljava/lang/IllegalArgumentException; {:try_start_83 .. :try_end_86} :catch_87

    return-void

    :catch_87
    move-exception p1

    sget-object p2, Lcom/google/android/gms/internal/zzcxt;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_91
    return-void
.end method

.method private final zzkz(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-boolean p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkci:Z

    if-eqz p1, :cond_f

    const/4 p1, 0x0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    return-object p1

    :cond_c
    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkch:Ljava/lang/String;

    return-object p1

    :cond_f
    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkch:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public final acquire(J)V
    .registers 14

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/zzcxt;->zzkz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    monitor-enter p0

    :try_start_6
    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcj:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_13

    iget p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkck:I

    if-lez p1, :cond_22

    :cond_13
    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkce:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p1

    if-nez p1, :cond_22

    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcj:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    iput p2, p0, Lcom/google/android/gms/internal/zzcxt;->zzkck:I

    :cond_22
    iget-boolean p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkci:Z

    const/4 v10, 0x1

    if-eqz p1, :cond_4f

    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcj:Ljava/util/Map;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Integer;

    if-nez p1, :cond_40

    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcj:Ljava/util/Map;

    new-array v0, v10, [Ljava/lang/Integer;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, p2

    invoke-interface {p1, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x1

    goto :goto_4d

    :cond_40
    aget-object v0, p1, p2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/2addr v0, v10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p1, p2

    :goto_4d
    if-nez p2, :cond_57

    :cond_4f
    iget-boolean p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkci:Z

    if-nez p1, :cond_78

    iget p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkck:I

    if-nez p1, :cond_78

    :cond_57
    invoke-static {}, Lcom/google/android/gms/common/stats/zze;->zzamf()Lcom/google/android/gms/common/stats/zze;

    iget-object v0, p0, Lcom/google/android/gms/internal/zzcxt;->mContext:Landroid/content/Context;

    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkce:Landroid/os/PowerManager$WakeLock;

    invoke-static {p1, v4}, Lcom/google/android/gms/common/stats/zzc;->zza(Landroid/os/PowerManager$WakeLock;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x7

    iget-object v3, p0, Lcom/google/android/gms/internal/zzcxt;->zzgdn:Ljava/lang/String;

    const/4 v5, 0x0

    iget v6, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcg:I

    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcf:Landroid/os/WorkSource;

    invoke-static {p1}, Lcom/google/android/gms/common/util/zzy;->zzb(Landroid/os/WorkSource;)Ljava/util/List;

    move-result-object v7

    const-wide/16 v8, 0x3e8

    invoke-static/range {v0 .. v9}, Lcom/google/android/gms/common/stats/zze;->zza(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;J)V

    iget p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkck:I

    add-int/2addr p1, v10

    iput p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkck:I

    :cond_78
    monitor-exit p0
    :try_end_79
    .catchall {:try_start_6 .. :try_end_79} :catchall_81

    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkce:Landroid/os/PowerManager$WakeLock;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, v0, v1}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    return-void

    :catchall_81
    move-exception p1

    :try_start_82
    monitor-exit p0
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_81

    throw p1
.end method

.method public final isHeld()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkce:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    return v0
.end method

.method public final release()V
    .registers 11

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/zzcxt;->zzkz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    monitor-enter p0

    :try_start_6
    iget-boolean v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkci:Z

    const/4 v9, 0x1

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcj:Ljava/util/Map;

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Integer;

    const/4 v1, 0x0

    if-nez v0, :cond_17

    goto :goto_33

    :cond_17
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v9, :cond_26

    iget-object v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcj:Ljava/util/Map;

    invoke-interface {v0, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    goto :goto_33

    :cond_26
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sub-int/2addr v2, v9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    :goto_33
    if-nez v1, :cond_3d

    :cond_35
    iget-boolean v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkci:Z

    if-nez v0, :cond_5d

    iget v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkck:I

    if-ne v0, v9, :cond_5d

    :cond_3d
    invoke-static {}, Lcom/google/android/gms/common/stats/zze;->zzamf()Lcom/google/android/gms/common/stats/zze;

    iget-object v1, p0, Lcom/google/android/gms/internal/zzcxt;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkce:Landroid/os/PowerManager$WakeLock;

    invoke-static {v0, v5}, Lcom/google/android/gms/common/stats/zzc;->zza(Landroid/os/PowerManager$WakeLock;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    iget-object v4, p0, Lcom/google/android/gms/internal/zzcxt;->zzgdn:Ljava/lang/String;

    const/4 v6, 0x0

    iget v7, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcg:I

    iget-object v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkcf:Landroid/os/WorkSource;

    invoke-static {v0}, Lcom/google/android/gms/common/util/zzy;->zzb(Landroid/os/WorkSource;)Ljava/util/List;

    move-result-object v8

    invoke-static/range {v1 .. v8}, Lcom/google/android/gms/common/stats/zze;->zza(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)V

    iget v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkck:I

    sub-int/2addr v0, v9

    iput v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkck:I

    :cond_5d
    monitor-exit p0
    :try_end_5e
    .catchall {:try_start_6 .. :try_end_5e} :catchall_64

    :try_start_5e
    iget-object v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkce:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_63
    .catch Ljava/lang/RuntimeException; {:try_start_5e .. :try_end_63} :catch_63

    :catch_63
    return-void

    :catchall_64
    move-exception v0

    :try_start_65
    monitor-exit p0
    :try_end_66
    .catchall {:try_start_65 .. :try_end_66} :catchall_64

    throw v0
.end method

.method public final setReferenceCounted(Z)V
    .registers 3

    iget-object p1, p0, Lcom/google/android/gms/internal/zzcxt;->zzkce:Landroid/os/PowerManager$WakeLock;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    iput-boolean v0, p0, Lcom/google/android/gms/internal/zzcxt;->zzkci:Z

    return-void
.end method
