.class final Lcom/google/android/gms/internal/zzfip;
.super Lcom/google/android/gms/internal/zzfin;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/zzfin<",
        "Lcom/google/android/gms/internal/zzfio;",
        "Lcom/google/android/gms/internal/zzfio;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzfin;-><init>()V

    return-void
.end method


# virtual methods
.method final synthetic zzb(Ljava/lang/Object;Lcom/google/android/gms/internal/zzfji;)V
    .registers 3

    check-cast p1, Lcom/google/android/gms/internal/zzfio;

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/zzfio;->zza(Lcom/google/android/gms/internal/zzfji;)V

    return-void
.end method

.method final synthetic zzcq(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lcom/google/android/gms/internal/zzffu;

    iget-object p1, p1, Lcom/google/android/gms/internal/zzffu;->zzpgr:Lcom/google/android/gms/internal/zzfio;

    return-object p1
.end method

.method final synthetic zzcr(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lcom/google/android/gms/internal/zzfio;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzfio;->zzczw()I

    move-result p1

    return p1
.end method
