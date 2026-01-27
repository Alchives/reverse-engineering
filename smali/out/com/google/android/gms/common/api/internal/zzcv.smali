.class public final Lcom/google/android/gms/common/api/internal/zzcv;
.super Lcom/google/android/gms/internal/zzcxi;

# interfaces
.implements Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;
.implements Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;


# static fields
.field private static zzfut:Lcom/google/android/gms/common/api/Api$zza;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/Api$zza<",
            "+",
            "Lcom/google/android/gms/internal/zzcxd;",
            "Lcom/google/android/gms/internal/zzcxe;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private zzehs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/google/android/gms/common/api/Scope;",
            ">;"
        }
    .end annotation
.end field

.field private final zzfls:Lcom/google/android/gms/common/api/Api$zza;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/Api$zza<",
            "+",
            "Lcom/google/android/gms/internal/zzcxd;",
            "Lcom/google/android/gms/internal/zzcxe;",
            ">;"
        }
    .end annotation
.end field

.field private zzfpx:Lcom/google/android/gms/common/internal/zzr;

.field private zzfrd:Lcom/google/android/gms/internal/zzcxd;

.field private zzfuu:Lcom/google/android/gms/common/api/internal/zzcy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/zzcxa;->zzebg:Lcom/google/android/gms/common/api/Api$zza;

    sput-object v0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfut:Lcom/google/android/gms/common/api/Api$zza;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/google/android/gms/common/internal/zzr;)V
    .registers 5

    sget-object v0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfut:Lcom/google/android/gms/common/api/Api$zza;

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/google/android/gms/common/api/internal/zzcv;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/google/android/gms/common/internal/zzr;Lcom/google/android/gms/common/api/Api$zza;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/google/android/gms/common/internal/zzr;Lcom/google/android/gms/common/api/Api$zza;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/os/Handler;",
            "Lcom/google/android/gms/common/internal/zzr;",
            "Lcom/google/android/gms/common/api/Api$zza<",
            "+",
            "Lcom/google/android/gms/internal/zzcxd;",
            "Lcom/google/android/gms/internal/zzcxe;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzcxi;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/common/api/internal/zzcv;->mHandler:Landroid/os/Handler;

    const-string p1, "ClientSettings must not be null"

    invoke-static {p3, p1}, Lcom/google/android/gms/common/internal/zzbq;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/internal/zzr;

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfpx:Lcom/google/android/gms/common/internal/zzr;

    invoke-virtual {p3}, Lcom/google/android/gms/common/internal/zzr;->zzakv()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzehs:Ljava/util/Set;

    iput-object p4, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfls:Lcom/google/android/gms/common/api/Api$zza;

    return-void
.end method

.method static synthetic zza(Lcom/google/android/gms/common/api/internal/zzcv;)Lcom/google/android/gms/common/api/internal/zzcy;
    .registers 1

    iget-object p0, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfuu:Lcom/google/android/gms/common/api/internal/zzcy;

    return-object p0
.end method

.method static synthetic zza(Lcom/google/android/gms/common/api/internal/zzcv;Lcom/google/android/gms/internal/zzcxq;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/google/android/gms/common/api/internal/zzcv;->zzc(Lcom/google/android/gms/internal/zzcxq;)V

    return-void
.end method

.method private final zzc(Lcom/google/android/gms/internal/zzcxq;)V
    .registers 5

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzcxq;->zzahf()Lcom/google/android/gms/common/ConnectionResult;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/ConnectionResult;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-virtual {p1}, Lcom/google/android/gms/internal/zzcxq;->zzbdi()Lcom/google/android/gms/common/internal/zzbt;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/zzbt;->zzahf()Lcom/google/android/gms/common/ConnectionResult;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/ConnectionResult;->isSuccess()Z

    move-result v1

    if-nez v1, :cond_4e

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x30

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Sign-in succeeded with resolve account failure: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/Exception;

    invoke-direct {v1}, Ljava/lang/Exception;-><init>()V

    const-string v2, "SignInCoordinator"

    invoke-static {v2, p1, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_43
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfuu:Lcom/google/android/gms/common/api/internal/zzcy;

    invoke-interface {p1, v0}, Lcom/google/android/gms/common/api/internal/zzcy;->zzh(Lcom/google/android/gms/common/ConnectionResult;)V

    :goto_48
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfrd:Lcom/google/android/gms/internal/zzcxd;

    invoke-interface {p1}, Lcom/google/android/gms/internal/zzcxd;->disconnect()V

    return-void

    :cond_4e
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfuu:Lcom/google/android/gms/common/api/internal/zzcy;

    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/zzbt;->zzalp()Lcom/google/android/gms/common/internal/zzan;

    move-result-object p1

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzehs:Ljava/util/Set;

    invoke-interface {v0, p1, v1}, Lcom/google/android/gms/common/api/internal/zzcy;->zzb(Lcom/google/android/gms/common/internal/zzan;Ljava/util/Set;)V

    goto :goto_48
.end method


# virtual methods
.method public final onConnected(Landroid/os/Bundle;)V
    .registers 2

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfrd:Lcom/google/android/gms/internal/zzcxd;

    invoke-interface {p1, p0}, Lcom/google/android/gms/internal/zzcxd;->zza(Lcom/google/android/gms/internal/zzcxj;)V

    return-void
.end method

.method public final onConnectionFailed(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfuu:Lcom/google/android/gms/common/api/internal/zzcy;

    invoke-interface {v0, p1}, Lcom/google/android/gms/common/api/internal/zzcy;->zzh(Lcom/google/android/gms/common/ConnectionResult;)V

    return-void
.end method

.method public final onConnectionSuspended(I)V
    .registers 2

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfrd:Lcom/google/android/gms/internal/zzcxd;

    invoke-interface {p1}, Lcom/google/android/gms/internal/zzcxd;->disconnect()V

    return-void
.end method

.method public final zza(Lcom/google/android/gms/common/api/internal/zzcy;)V
    .registers 11

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfrd:Lcom/google/android/gms/internal/zzcxd;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/google/android/gms/internal/zzcxd;->disconnect()V

    :cond_7
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfpx:Lcom/google/android/gms/common/internal/zzr;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/internal/zzr;->zzc(Ljava/lang/Integer;)V

    iget-object v2, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfls:Lcom/google/android/gms/common/api/Api$zza;

    iget-object v3, p0, Lcom/google/android/gms/common/api/internal/zzcv;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zzcv;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v4

    iget-object v5, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfpx:Lcom/google/android/gms/common/internal/zzr;

    invoke-virtual {v5}, Lcom/google/android/gms/common/internal/zzr;->zzalb()Lcom/google/android/gms/internal/zzcxe;

    move-result-object v6

    move-object v7, p0

    move-object v8, p0

    invoke-virtual/range {v2 .. v8}, Lcom/google/android/gms/common/api/Api$zza;->zza(Landroid/content/Context;Landroid/os/Looper;Lcom/google/android/gms/common/internal/zzr;Ljava/lang/Object;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/common/api/Api$zze;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/zzcxd;

    iput-object v0, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfrd:Lcom/google/android/gms/internal/zzcxd;

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfuu:Lcom/google/android/gms/common/api/internal/zzcy;

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzehs:Ljava/util/Set;

    if-eqz p1, :cond_41

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3b

    goto :goto_41

    :cond_3b
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfrd:Lcom/google/android/gms/internal/zzcxd;

    invoke-interface {p1}, Lcom/google/android/gms/internal/zzcxd;->connect()V

    return-void

    :cond_41
    :goto_41
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/zzcv;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/google/android/gms/common/api/internal/zzcw;

    invoke-direct {v0, p0}, Lcom/google/android/gms/common/api/internal/zzcw;-><init>(Lcom/google/android/gms/common/api/internal/zzcv;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final zzaje()Lcom/google/android/gms/internal/zzcxd;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfrd:Lcom/google/android/gms/internal/zzcxd;

    return-object v0
.end method

.method public final zzajq()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zzcv;->zzfrd:Lcom/google/android/gms/internal/zzcxd;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/google/android/gms/internal/zzcxd;->disconnect()V

    :cond_7
    return-void
.end method

.method public final zzb(Lcom/google/android/gms/internal/zzcxq;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zzcv;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/google/android/gms/common/api/internal/zzcx;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/common/api/internal/zzcx;-><init>(Lcom/google/android/gms/common/api/internal/zzcv;Lcom/google/android/gms/internal/zzcxq;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
