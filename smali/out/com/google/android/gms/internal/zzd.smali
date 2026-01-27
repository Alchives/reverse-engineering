.class public final Lcom/google/android/gms/internal/zzd;
.super Ljava/lang/Thread;


# static fields
.field private static final DEBUG:Z


# instance fields
.field private final zzh:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/google/android/gms/internal/zzr<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final zzi:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/google/android/gms/internal/zzr<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final zzj:Lcom/google/android/gms/internal/zzb;

.field private final zzk:Lcom/google/android/gms/internal/zzz;

.field private volatile zzl:Z

.field private final zzm:Lcom/google/android/gms/internal/zzf;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-boolean v0, Lcom/google/android/gms/internal/zzae;->DEBUG:Z

    sput-boolean v0, Lcom/google/android/gms/internal/zzd;->DEBUG:Z

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/BlockingQueue;Lcom/google/android/gms/internal/zzb;Lcom/google/android/gms/internal/zzz;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/google/android/gms/internal/zzr<",
            "*>;>;",
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/google/android/gms/internal/zzr<",
            "*>;>;",
            "Lcom/google/android/gms/internal/zzb;",
            "Lcom/google/android/gms/internal/zzz;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/zzd;->zzl:Z

    iput-object p1, p0, Lcom/google/android/gms/internal/zzd;->zzh:Ljava/util/concurrent/BlockingQueue;

    iput-object p2, p0, Lcom/google/android/gms/internal/zzd;->zzi:Ljava/util/concurrent/BlockingQueue;

    iput-object p3, p0, Lcom/google/android/gms/internal/zzd;->zzj:Lcom/google/android/gms/internal/zzb;

    iput-object p4, p0, Lcom/google/android/gms/internal/zzd;->zzk:Lcom/google/android/gms/internal/zzz;

    new-instance p1, Lcom/google/android/gms/internal/zzf;

    invoke-direct {p1, p0}, Lcom/google/android/gms/internal/zzf;-><init>(Lcom/google/android/gms/internal/zzd;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/zzd;->zzm:Lcom/google/android/gms/internal/zzf;

    return-void
.end method

.method static synthetic zza(Lcom/google/android/gms/internal/zzd;)Ljava/util/concurrent/BlockingQueue;
    .registers 1

    iget-object p0, p0, Lcom/google/android/gms/internal/zzd;->zzi:Ljava/util/concurrent/BlockingQueue;

    return-object p0
.end method

.method static synthetic zzb(Lcom/google/android/gms/internal/zzd;)Lcom/google/android/gms/internal/zzz;
    .registers 1

    iget-object p0, p0, Lcom/google/android/gms/internal/zzd;->zzk:Lcom/google/android/gms/internal/zzz;

    return-object p0
.end method


# virtual methods
.method public final quit()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/zzd;->zzl:Z

    invoke-virtual {p0}, Lcom/google/android/gms/internal/zzd;->interrupt()V

    return-void
.end method

.method public final run()V
    .registers 11

    sget-boolean v0, Lcom/google/android/gms/internal/zzd;->DEBUG:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "start new dispatcher"

    invoke-static {v2, v0}, Lcom/google/android/gms/internal/zzae;->zza(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_c
    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    iget-object v0, p0, Lcom/google/android/gms/internal/zzd;->zzj:Lcom/google/android/gms/internal/zzb;

    invoke-interface {v0}, Lcom/google/android/gms/internal/zzb;->initialize()V

    :cond_16
    :goto_16
    :try_start_16
    iget-object v0, p0, Lcom/google/android/gms/internal/zzd;->zzh:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/zzr;

    const-string v2, "cache-queue-take"

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/zzr;->zzb(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/zzd;->zzj:Lcom/google/android/gms/internal/zzb;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/zzr;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/google/android/gms/internal/zzb;->zza(Ljava/lang/String;)Lcom/google/android/gms/internal/zzc;

    move-result-object v2

    if-nez v2, :cond_42

    const-string v2, "cache-miss"

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/zzr;->zzb(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/zzd;->zzm:Lcom/google/android/gms/internal/zzf;

    invoke-static {v2, v0}, Lcom/google/android/gms/internal/zzf;->zza(Lcom/google/android/gms/internal/zzf;Lcom/google/android/gms/internal/zzr;)Z

    move-result v2

    if-nez v2, :cond_16

    iget-object v2, p0, Lcom/google/android/gms/internal/zzd;->zzi:Ljava/util/concurrent/BlockingQueue;

    :goto_3e
    invoke-interface {v2, v0}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V

    goto :goto_16

    :cond_42
    invoke-virtual {v2}, Lcom/google/android/gms/internal/zzc;->zza()Z

    move-result v3

    if-eqz v3, :cond_5b

    const-string v3, "cache-hit-expired"

    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/zzr;->zzb(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/zzr;->zza(Lcom/google/android/gms/internal/zzc;)Lcom/google/android/gms/internal/zzr;

    iget-object v2, p0, Lcom/google/android/gms/internal/zzd;->zzm:Lcom/google/android/gms/internal/zzf;

    invoke-static {v2, v0}, Lcom/google/android/gms/internal/zzf;->zza(Lcom/google/android/gms/internal/zzf;Lcom/google/android/gms/internal/zzr;)Z

    move-result v2

    if-nez v2, :cond_16

    iget-object v2, p0, Lcom/google/android/gms/internal/zzd;->zzi:Ljava/util/concurrent/BlockingQueue;

    goto :goto_3e

    :cond_5b
    const-string v3, "cache-hit"

    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/zzr;->zzb(Ljava/lang/String;)V

    new-instance v3, Lcom/google/android/gms/internal/zzp;

    iget-object v4, v2, Lcom/google/android/gms/internal/zzc;->data:[B

    iget-object v5, v2, Lcom/google/android/gms/internal/zzc;->zzf:Ljava/util/Map;

    invoke-direct {v3, v4, v5}, Lcom/google/android/gms/internal/zzp;-><init>([BLjava/util/Map;)V

    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/zzr;->zza(Lcom/google/android/gms/internal/zzp;)Lcom/google/android/gms/internal/zzw;

    move-result-object v3

    const-string v4, "cache-hit-parsed"

    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/zzr;->zzb(Ljava/lang/String;)V

    iget-wide v4, v2, Lcom/google/android/gms/internal/zzc;->zze:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const/4 v8, 0x1

    cmp-long v9, v4, v6

    if-gez v9, :cond_7f

    const/4 v4, 0x1

    goto :goto_80

    :cond_7f
    const/4 v4, 0x0

    :goto_80
    if-nez v4, :cond_88

    iget-object v2, p0, Lcom/google/android/gms/internal/zzd;->zzk:Lcom/google/android/gms/internal/zzz;

    :goto_84
    invoke-interface {v2, v0, v3}, Lcom/google/android/gms/internal/zzz;->zzb(Lcom/google/android/gms/internal/zzr;Lcom/google/android/gms/internal/zzw;)V

    goto :goto_16

    :cond_88
    const-string v4, "cache-hit-refresh-needed"

    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/zzr;->zzb(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/zzr;->zza(Lcom/google/android/gms/internal/zzc;)Lcom/google/android/gms/internal/zzr;

    iput-boolean v8, v3, Lcom/google/android/gms/internal/zzw;->zzbj:Z

    iget-object v2, p0, Lcom/google/android/gms/internal/zzd;->zzm:Lcom/google/android/gms/internal/zzf;

    invoke-static {v2, v0}, Lcom/google/android/gms/internal/zzf;->zza(Lcom/google/android/gms/internal/zzf;Lcom/google/android/gms/internal/zzr;)Z

    move-result v2

    if-nez v2, :cond_a6

    iget-object v2, p0, Lcom/google/android/gms/internal/zzd;->zzk:Lcom/google/android/gms/internal/zzz;

    new-instance v4, Lcom/google/android/gms/internal/zze;

    invoke-direct {v4, p0, v0}, Lcom/google/android/gms/internal/zze;-><init>(Lcom/google/android/gms/internal/zzd;Lcom/google/android/gms/internal/zzr;)V

    invoke-interface {v2, v0, v3, v4}, Lcom/google/android/gms/internal/zzz;->zza(Lcom/google/android/gms/internal/zzr;Lcom/google/android/gms/internal/zzw;Ljava/lang/Runnable;)V

    goto/16 :goto_16

    :cond_a6
    iget-object v2, p0, Lcom/google/android/gms/internal/zzd;->zzk:Lcom/google/android/gms/internal/zzz;
    :try_end_a8
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_a8} :catch_a9

    goto :goto_84

    :catch_a9
    nop

    iget-boolean v0, p0, Lcom/google/android/gms/internal/zzd;->zzl:Z

    if-eqz v0, :cond_16

    return-void
.end method
