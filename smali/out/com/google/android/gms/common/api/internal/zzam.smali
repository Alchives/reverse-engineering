.class final Lcom/google/android/gms/common/api/internal/zzam;
.super Lcom/google/android/gms/common/api/internal/zzbj;


# instance fields
.field private synthetic zzfqx:Lcom/google/android/gms/common/api/internal/zzal;


# direct methods
.method constructor <init>(Lcom/google/android/gms/common/api/internal/zzal;Lcom/google/android/gms/common/api/internal/zzbh;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/zzam;->zzfqx:Lcom/google/android/gms/common/api/internal/zzal;

    invoke-direct {p0, p2}, Lcom/google/android/gms/common/api/internal/zzbj;-><init>(Lcom/google/android/gms/common/api/internal/zzbh;)V

    return-void
.end method


# virtual methods
.method public final zzaib()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zzam;->zzfqx:Lcom/google/android/gms/common/api/internal/zzal;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/internal/zzal;->onConnectionSuspended(I)V

    return-void
.end method
