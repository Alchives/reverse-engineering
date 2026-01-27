.class final synthetic Lcom/google/android/gms/internal/zzfgw;
.super Ljava/lang/Object;


# static fields
.field static final synthetic zzpgo:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/google/android/gms/internal/zzfiy;->values()[Lcom/google/android/gms/internal/zzfiy;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/google/android/gms/internal/zzfgw;->zzpgo:[I

    :try_start_9
    sget-object v1, Lcom/google/android/gms/internal/zzfiy;->zzplz:Lcom/google/android/gms/internal/zzfiy;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfiy;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/google/android/gms/internal/zzfgw;->zzpgo:[I

    sget-object v1, Lcom/google/android/gms/internal/zzfiy;->zzpmc:Lcom/google/android/gms/internal/zzfiy;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfiy;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/google/android/gms/internal/zzfgw;->zzpgo:[I

    sget-object v1, Lcom/google/android/gms/internal/zzfiy;->zzply:Lcom/google/android/gms/internal/zzfiy;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfiy;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method
