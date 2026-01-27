.class final Lcom/google/android/gms/internal/zzk;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final zzx:Lcom/google/android/gms/internal/zzr;

.field private final zzy:Lcom/google/android/gms/internal/zzw;

.field private final zzz:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/zzi;Lcom/google/android/gms/internal/zzr;Lcom/google/android/gms/internal/zzw;Ljava/lang/Runnable;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/zzk;->zzx:Lcom/google/android/gms/internal/zzr;

    iput-object p3, p0, Lcom/google/android/gms/internal/zzk;->zzy:Lcom/google/android/gms/internal/zzw;

    iput-object p4, p0, Lcom/google/android/gms/internal/zzk;->zzz:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/zzk;->zzy:Lcom/google/android/gms/internal/zzw;

    iget-object v0, v0, Lcom/google/android/gms/internal/zzw;->zzbi:Lcom/google/android/gms/internal/zzad;

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/google/android/gms/internal/zzk;->zzx:Lcom/google/android/gms/internal/zzr;

    iget-object v1, p0, Lcom/google/android/gms/internal/zzk;->zzy:Lcom/google/android/gms/internal/zzw;

    iget-object v1, v1, Lcom/google/android/gms/internal/zzw;->result:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/zzr;->zza(Ljava/lang/Object;)V

    goto :goto_1e

    :cond_15
    iget-object v0, p0, Lcom/google/android/gms/internal/zzk;->zzx:Lcom/google/android/gms/internal/zzr;

    iget-object v1, p0, Lcom/google/android/gms/internal/zzk;->zzy:Lcom/google/android/gms/internal/zzw;

    iget-object v1, v1, Lcom/google/android/gms/internal/zzw;->zzbi:Lcom/google/android/gms/internal/zzad;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/zzr;->zzb(Lcom/google/android/gms/internal/zzad;)V

    :goto_1e
    iget-object v0, p0, Lcom/google/android/gms/internal/zzk;->zzy:Lcom/google/android/gms/internal/zzw;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/zzw;->zzbj:Z

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/google/android/gms/internal/zzk;->zzx:Lcom/google/android/gms/internal/zzr;

    const-string v1, "intermediate-response"

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/zzr;->zzb(Ljava/lang/String;)V

    goto :goto_33

    :cond_2c
    iget-object v0, p0, Lcom/google/android/gms/internal/zzk;->zzx:Lcom/google/android/gms/internal/zzr;

    const-string v1, "done"

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/zzr;->zzc(Ljava/lang/String;)V

    :goto_33
    iget-object v0, p0, Lcom/google/android/gms/internal/zzk;->zzz:Ljava/lang/Runnable;

    if-eqz v0, :cond_3a

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_3a
    return-void
.end method
