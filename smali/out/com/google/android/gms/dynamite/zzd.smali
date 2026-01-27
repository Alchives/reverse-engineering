.class final Lcom/google/android/gms/dynamite/zzd;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/dynamite/DynamiteModule$zzd;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final zza(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/dynamite/zzi;)Lcom/google/android/gms/dynamite/zzj;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/dynamite/DynamiteModule$zzc;
        }
    .end annotation

    new-instance v0, Lcom/google/android/gms/dynamite/zzj;

    invoke-direct {v0}, Lcom/google/android/gms/dynamite/zzj;-><init>()V

    invoke-interface {p3, p1, p2}, Lcom/google/android/gms/dynamite/zzi;->zzab(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/google/android/gms/dynamite/zzj;->zzgxg:I

    const/4 v1, 0x1

    invoke-interface {p3, p1, p2, v1}, Lcom/google/android/gms/dynamite/zzi;->zzc(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result p1

    iput p1, v0, Lcom/google/android/gms/dynamite/zzj;->zzgxh:I

    iget p1, v0, Lcom/google/android/gms/dynamite/zzj;->zzgxg:I

    if-nez p1, :cond_1c

    iget p1, v0, Lcom/google/android/gms/dynamite/zzj;->zzgxh:I

    if-nez p1, :cond_1c

    const/4 p1, 0x0

    goto :goto_23

    :cond_1c
    iget p1, v0, Lcom/google/android/gms/dynamite/zzj;->zzgxg:I

    iget p2, v0, Lcom/google/android/gms/dynamite/zzj;->zzgxh:I

    if-lt p1, p2, :cond_26

    const/4 p1, -0x1

    :goto_23
    iput p1, v0, Lcom/google/android/gms/dynamite/zzj;->zzgxi:I

    goto :goto_28

    :cond_26
    iput v1, v0, Lcom/google/android/gms/dynamite/zzj;->zzgxi:I

    :goto_28
    return-object v0
.end method
