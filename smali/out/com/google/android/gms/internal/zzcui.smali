.class public abstract Lcom/google/android/gms/internal/zzcui;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static zzair:Landroid/content/Context; = null

.field private static zzcek:Z = false

.field private static final zzjwy:Ljava/lang/Object;

.field private static zzjwz:Ljava/lang/Boolean;


# instance fields
.field private final zzjxa:Lcom/google/android/gms/internal/zzcup;

.field final zzjxb:Ljava/lang/String;

.field private final zzjxc:Ljava/lang/String;

.field private final zzjxd:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private zzjxe:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/zzcui;->zzjwy:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Lcom/google/android/gms/internal/zzcup;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/zzcup;",
            "Ljava/lang/String;",
            "TT;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzcui;->zzjxe:Ljava/lang/Object;

    invoke-static {p1}, Lcom/google/android/gms/internal/zzcup;->zza(Lcom/google/android/gms/internal/zzcup;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1b

    invoke-static {p1}, Lcom/google/android/gms/internal/zzcup;->zzb(Lcom/google/android/gms/internal/zzcup;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_13

    goto :goto_1b

    :cond_13
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Must pass a valid SharedPreferences file name or ContentProvider URI"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1b
    :goto_1b
    invoke-static {p1}, Lcom/google/android/gms/internal/zzcup;->zza(Lcom/google/android/gms/internal/zzcup;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_30

    invoke-static {p1}, Lcom/google/android/gms/internal/zzcup;->zzb(Lcom/google/android/gms/internal/zzcup;)Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_28

    goto :goto_30

    :cond_28
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Must pass one of SharedPreferences file name or ContentProvider URI"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_30
    :goto_30
    iput-object p1, p0, Lcom/google/android/gms/internal/zzcui;->zzjxa:Lcom/google/android/gms/internal/zzcup;

    invoke-static {p1}, Lcom/google/android/gms/internal/zzcup;->zzc(Lcom/google/android/gms/internal/zzcup;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_49

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4f

    :cond_49
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v0, v1

    :goto_4f
    iput-object v0, p0, Lcom/google/android/gms/internal/zzcui;->zzjxc:Ljava/lang/String;

    invoke-static {p1}, Lcom/google/android/gms/internal/zzcup;->zzd(Lcom/google/android/gms/internal/zzcup;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_68

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_6e

    :cond_68
    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object p1, p2

    :goto_6e
    iput-object p1, p0, Lcom/google/android/gms/internal/zzcui;->zzjxb:Ljava/lang/String;

    iput-object p3, p0, Lcom/google/android/gms/internal/zzcui;->zzjxd:Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/gms/internal/zzcup;Ljava/lang/String;Ljava/lang/Object;Lcom/google/android/gms/internal/zzcum;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/internal/zzcui;-><init>(Lcom/google/android/gms/internal/zzcup;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static zza(Lcom/google/android/gms/internal/zzcup;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/internal/zzcui;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/zzcup;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/google/android/gms/internal/zzcui<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/google/android/gms/internal/zzcun;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/android/gms/internal/zzcun;-><init>(Lcom/google/android/gms/internal/zzcup;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static zza(Lcom/google/android/gms/internal/zzcuo;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/android/gms/internal/zzcuo<",
            "TV;>;)TV;"
        }
    .end annotation

    :try_start_0
    invoke-interface {p0}, Lcom/google/android/gms/internal/zzcuo;->zzbct()Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_4} :catch_5

    goto :goto_10

    :catch_5
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    :try_start_9
    invoke-interface {p0}, Lcom/google/android/gms/internal/zzcuo;->zzbct()Ljava/lang/Object;

    move-result-object p0
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_11

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    :goto_10
    return-object p0

    :catchall_11
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0
.end method

.method static synthetic zzb(Lcom/google/android/gms/internal/zzcup;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/internal/zzcui;
    .registers 3

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/zzcui;->zza(Lcom/google/android/gms/internal/zzcup;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/internal/zzcui;

    move-result-object p0

    return-object p0
.end method

.method private final zzbcp()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const-string v0, "gms:phenotype:phenotype_flag:debug_bypass_phenotype"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/zzcui;->zzg(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_74

    iget-object v0, p0, Lcom/google/android/gms/internal/zzcui;->zzjxa:Lcom/google/android/gms/internal/zzcup;

    invoke-static {v0}, Lcom/google/android/gms/internal/zzcup;->zzb(Lcom/google/android/gms/internal/zzcup;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_34

    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzair:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/zzcui;->zzjxa:Lcom/google/android/gms/internal/zzcup;

    invoke-static {v1}, Lcom/google/android/gms/internal/zzcup;->zzb(Lcom/google/android/gms/internal/zzcup;)Landroid/net/Uri;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/zzctv;->zza(Landroid/content/ContentResolver;Landroid/net/Uri;)Lcom/google/android/gms/internal/zzctv;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/internal/zzcuj;

    invoke-direct {v1, p0, v0}, Lcom/google/android/gms/internal/zzcuj;-><init>(Lcom/google/android/gms/internal/zzcui;Lcom/google/android/gms/internal/zzctv;)V

    invoke-static {v1}, Lcom/google/android/gms/internal/zzcui;->zza(Lcom/google/android/gms/internal/zzcuo;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_74

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/zzcui;->zzkt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_34
    iget-object v0, p0, Lcom/google/android/gms/internal/zzcui;->zzjxa:Lcom/google/android/gms/internal/zzcup;

    invoke-static {v0}, Lcom/google/android/gms/internal/zzcup;->zza(Lcom/google/android/gms/internal/zzcup;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_74

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v0, v3, :cond_5b

    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzair:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->isDeviceProtectedStorage()Z

    move-result v0

    if-nez v0, :cond_5b

    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzair:Landroid/content/Context;

    const-class v3, Landroid/os/UserManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    if-nez v0, :cond_5b

    return-object v2

    :cond_5b
    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzair:Landroid/content/Context;

    iget-object v3, p0, Lcom/google/android/gms/internal/zzcui;->zzjxa:Lcom/google/android/gms/internal/zzcup;

    invoke-static {v3}, Lcom/google/android/gms/internal/zzcup;->zza(Lcom/google/android/gms/internal/zzcup;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/zzcui;->zzjxb:Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_74

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/zzcui;->zzb(Landroid/content/SharedPreferences;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_74
    return-object v2
.end method

.method private final zzbcq()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/zzcui;->zzjxa:Lcom/google/android/gms/internal/zzcup;

    invoke-static {v0}, Lcom/google/android/gms/internal/zzcup;->zzf(Lcom/google/android/gms/internal/zzcup;)Z

    move-result v0

    if-nez v0, :cond_20

    invoke-static {}, Lcom/google/android/gms/internal/zzcui;->zzbcr()Z

    move-result v0

    if-eqz v0, :cond_20

    new-instance v0, Lcom/google/android/gms/internal/zzcuk;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/zzcuk;-><init>(Lcom/google/android/gms/internal/zzcui;)V

    invoke-static {v0}, Lcom/google/android/gms/internal/zzcui;->zza(Lcom/google/android/gms/internal/zzcuo;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_20

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/zzcui;->zzkt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_20
    const/4 v0, 0x0

    return-object v0
.end method

.method private static zzbcr()Z
    .registers 3

    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzjwz:Ljava/lang/Boolean;

    if-nez v0, :cond_1a

    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzair:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    const-string v2, "com.google.android.providers.gsf.permission.READ_GSERVICES"

    invoke-static {v0, v2}, Landroidx/core/content/PermissionChecker;->checkCallingOrSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_12

    const/4 v1, 0x1

    :cond_12
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzcui;->zzjwz:Ljava/lang/Boolean;

    goto :goto_1a

    :cond_19
    return v1

    :cond_1a
    :goto_1a
    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzjwz:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static zzdz(Landroid/content/Context;)V
    .registers 4

    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzair:Landroid/content/Context;

    if-nez v0, :cond_2d

    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzjwy:Ljava/lang/Object;

    monitor-enter v0

    :try_start_7
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_14

    invoke-virtual {p0}, Landroid/content/Context;->isDeviceProtectedStorage()Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_1c

    :cond_14
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object p0, v1

    :goto_1c
    sget-object v1, Lcom/google/android/gms/internal/zzcui;->zzair:Landroid/content/Context;

    if-eq v1, p0, :cond_23

    const/4 v1, 0x0

    sput-object v1, Lcom/google/android/gms/internal/zzcui;->zzjwz:Ljava/lang/Boolean;

    :cond_23
    sput-object p0, Lcom/google/android/gms/internal/zzcui;->zzair:Landroid/content/Context;

    monitor-exit v0
    :try_end_26
    .catchall {:try_start_7 .. :try_end_26} :catchall_2a

    const/4 p0, 0x0

    sput-boolean p0, Lcom/google/android/gms/internal/zzcui;->zzcek:Z

    goto :goto_2d

    :catchall_2a
    move-exception p0

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p0

    :cond_2d
    :goto_2d
    return-void
.end method

.method static zzg(Ljava/lang/String;Z)Z
    .registers 3

    invoke-static {}, Lcom/google/android/gms/internal/zzcui;->zzbcr()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_17

    new-instance p1, Lcom/google/android/gms/internal/zzcul;

    invoke-direct {p1, p0, v0}, Lcom/google/android/gms/internal/zzcul;-><init>(Ljava/lang/String;Z)V

    invoke-static {p1}, Lcom/google/android/gms/internal/zzcui;->zza(Lcom/google/android/gms/internal/zzcuo;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_17
    return v0
.end method

.method static final synthetic zzh(Ljava/lang/String;Z)Ljava/lang/Boolean;
    .registers 3

    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzair:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p0, p1}, Lcom/google/android/gms/internal/zzdmf;->zza(Landroid/content/ContentResolver;Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzair:Landroid/content/Context;

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/google/android/gms/internal/zzcui;->zzjxa:Lcom/google/android/gms/internal/zzcup;

    invoke-static {v0}, Lcom/google/android/gms/internal/zzcup;->zze(Lcom/google/android/gms/internal/zzcup;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzcui;->zzbcq()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_13

    return-object v0

    :cond_13
    invoke-direct {p0}, Lcom/google/android/gms/internal/zzcui;->zzbcp()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_28

    return-object v0

    :cond_1a
    invoke-direct {p0}, Lcom/google/android/gms/internal/zzcui;->zzbcp()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_21

    return-object v0

    :cond_21
    invoke-direct {p0}, Lcom/google/android/gms/internal/zzcui;->zzbcq()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_28

    return-object v0

    :cond_28
    iget-object v0, p0, Lcom/google/android/gms/internal/zzcui;->zzjxd:Ljava/lang/Object;

    return-object v0

    :cond_2b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must call PhenotypeFlag.init() first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract zzb(Landroid/content/SharedPreferences;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            ")TT;"
        }
    .end annotation
.end method

.method final synthetic zzbcs()Ljava/lang/String;
    .registers 4

    sget-object v0, Lcom/google/android/gms/internal/zzcui;->zzair:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/zzcui;->zzjxc:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/google/android/gms/internal/zzdmf;->zza(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract zzkt(Ljava/lang/String;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation
.end method
