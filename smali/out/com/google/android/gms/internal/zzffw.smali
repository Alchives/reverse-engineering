.class public final Lcom/google/android/gms/internal/zzffw;
.super Lcom/google/android/gms/internal/zzffu;

# interfaces
.implements Lcom/google/android/gms/internal/zzfhg;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/zzffw$zza;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/zzffu<",
        "Lcom/google/android/gms/internal/zzffw;",
        "Lcom/google/android/gms/internal/zzffw$zza;",
        ">;",
        "Lcom/google/android/gms/internal/zzfhg;"
    }
.end annotation


# static fields
.field private static volatile zzbbk:Lcom/google/android/gms/internal/zzfhk;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzfhk<",
            "Lcom/google/android/gms/internal/zzffw;",
            ">;"
        }
    .end annotation
.end field

.field private static final zzphr:Lcom/google/android/gms/internal/zzffw;


# instance fields
.field private zzphq:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/google/android/gms/internal/zzffw;

    invoke-direct {v0}, Lcom/google/android/gms/internal/zzffw;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/zzffw;->zzphr:Lcom/google/android/gms/internal/zzffw;

    sget v1, Lcom/google/android/gms/internal/zzffu$zzg;->zzphh:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Lcom/google/android/gms/internal/zzffu;->zza(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Lcom/google/android/gms/internal/zzffu;->zzpgr:Lcom/google/android/gms/internal/zzfio;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/zzfio;->zzbiy()V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzffu;-><init>()V

    return-void
.end method

.method private final setValue(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/gms/internal/zzffw;->zzphq:I

    return-void
.end method

.method static synthetic zza(Lcom/google/android/gms/internal/zzffw;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/zzffw;->setValue(I)V

    return-void
.end method

.method public static zzcxw()Lcom/google/android/gms/internal/zzffw$zza;
    .registers 3

    sget-object v0, Lcom/google/android/gms/internal/zzffw;->zzphr:Lcom/google/android/gms/internal/zzffw;

    sget v1, Lcom/google/android/gms/internal/zzffu$zzg;->zzphj:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Lcom/google/android/gms/internal/zzffu;->zza(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/zzffu$zza;

    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/zzffu$zza;->zza(Lcom/google/android/gms/internal/zzffu;)Lcom/google/android/gms/internal/zzffu$zza;

    check-cast v1, Lcom/google/android/gms/internal/zzffu$zza;

    check-cast v1, Lcom/google/android/gms/internal/zzffw$zza;

    return-object v1
.end method

.method public static zzcxx()Lcom/google/android/gms/internal/zzffw;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/zzffw;->zzphr:Lcom/google/android/gms/internal/zzffw;

    return-object v0
.end method

.method static synthetic zzcxy()Lcom/google/android/gms/internal/zzffw;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/zzffw;->zzphr:Lcom/google/android/gms/internal/zzffw;

    return-object v0
.end method


# virtual methods
.method public final getValue()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/zzffw;->zzphq:I

    return v0
.end method

.method protected final zza(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    sget-object v0, Lcom/google/android/gms/internal/zzffx;->zzbbi:[I

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    aget p1, v0, p1

    const/4 v0, 0x0

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_bc

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1

    :pswitch_11
    return-object v0

    :pswitch_12
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1

    :pswitch_17
    sget-object p1, Lcom/google/android/gms/internal/zzffw;->zzbbk:Lcom/google/android/gms/internal/zzfhk;

    if-nez p1, :cond_30

    const-class p1, Lcom/google/android/gms/internal/zzffw;

    monitor-enter p1

    :try_start_1e
    sget-object p2, Lcom/google/android/gms/internal/zzffw;->zzbbk:Lcom/google/android/gms/internal/zzfhk;

    if-nez p2, :cond_2b

    new-instance p2, Lcom/google/android/gms/internal/zzffu$zzb;

    sget-object p3, Lcom/google/android/gms/internal/zzffw;->zzphr:Lcom/google/android/gms/internal/zzffw;

    invoke-direct {p2, p3}, Lcom/google/android/gms/internal/zzffu$zzb;-><init>(Lcom/google/android/gms/internal/zzffu;)V

    sput-object p2, Lcom/google/android/gms/internal/zzffw;->zzbbk:Lcom/google/android/gms/internal/zzfhk;

    :cond_2b
    monitor-exit p1

    goto :goto_30

    :catchall_2d
    move-exception p2

    monitor-exit p1
    :try_end_2f
    .catchall {:try_start_1e .. :try_end_2f} :catchall_2d

    throw p2

    :cond_30
    :goto_30
    sget-object p1, Lcom/google/android/gms/internal/zzffw;->zzbbk:Lcom/google/android/gms/internal/zzfhk;

    return-object p1

    :pswitch_33
    check-cast p2, Lcom/google/android/gms/internal/zzffb;

    check-cast p3, Lcom/google/android/gms/internal/zzffm;

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    :cond_3b
    :goto_3b
    if-nez p1, :cond_90

    :try_start_3d
    invoke-virtual {p2}, Lcom/google/android/gms/internal/zzffb;->zzcvt()I

    move-result p3

    if-eqz p3, :cond_6c

    const/16 v0, 0x8

    if-eq p3, v0, :cond_65

    and-int/lit8 v0, p3, 0x7

    const/4 v3, 0x4

    if-ne v0, v3, :cond_4e

    const/4 p3, 0x0

    goto :goto_62

    :cond_4e
    iget-object v0, p0, Lcom/google/android/gms/internal/zzffu;->zzpgr:Lcom/google/android/gms/internal/zzfio;

    invoke-static {}, Lcom/google/android/gms/internal/zzfio;->zzczu()Lcom/google/android/gms/internal/zzfio;

    move-result-object v3

    if-ne v0, v3, :cond_5c

    invoke-static {}, Lcom/google/android/gms/internal/zzfio;->zzczv()Lcom/google/android/gms/internal/zzfio;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzffu;->zzpgr:Lcom/google/android/gms/internal/zzfio;

    :cond_5c
    iget-object v0, p0, Lcom/google/android/gms/internal/zzffu;->zzpgr:Lcom/google/android/gms/internal/zzfio;

    invoke-virtual {v0, p3, p2}, Lcom/google/android/gms/internal/zzfio;->zzb(ILcom/google/android/gms/internal/zzffb;)Z

    move-result p3

    :goto_62
    if-nez p3, :cond_3b

    goto :goto_6c

    :cond_65
    invoke-virtual {p2}, Lcom/google/android/gms/internal/zzffb;->zzcvw()I

    move-result p3

    iput p3, p0, Lcom/google/android/gms/internal/zzffw;->zzphq:I
    :try_end_6b
    .catch Lcom/google/android/gms/internal/zzfge; {:try_start_3d .. :try_end_6b} :catch_84
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_6b} :catch_70
    .catchall {:try_start_3d .. :try_end_6b} :catchall_6e

    goto :goto_3b

    :cond_6c
    :goto_6c
    const/4 p1, 0x1

    goto :goto_3b

    :catchall_6e
    move-exception p1

    goto :goto_8f

    :catch_70
    move-exception p1

    :try_start_71
    new-instance p2, Ljava/lang/RuntimeException;

    new-instance p3, Lcom/google/android/gms/internal/zzfge;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Lcom/google/android/gms/internal/zzfge;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Lcom/google/android/gms/internal/zzfge;->zzi(Lcom/google/android/gms/internal/zzfhe;)Lcom/google/android/gms/internal/zzfge;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_84
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    invoke-virtual {p1, p0}, Lcom/google/android/gms/internal/zzfge;->zzi(Lcom/google/android/gms/internal/zzfhe;)Lcom/google/android/gms/internal/zzfge;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
    :try_end_8f
    .catchall {:try_start_71 .. :try_end_8f} :catchall_6e

    :goto_8f
    throw p1

    :cond_90
    :pswitch_90
    sget-object p1, Lcom/google/android/gms/internal/zzffw;->zzphr:Lcom/google/android/gms/internal/zzffw;

    return-object p1

    :pswitch_93
    check-cast p2, Lcom/google/android/gms/internal/zzffu$zzh;

    check-cast p3, Lcom/google/android/gms/internal/zzffw;

    iget p1, p0, Lcom/google/android/gms/internal/zzffw;->zzphq:I

    if-eqz p1, :cond_9d

    const/4 v0, 0x1

    goto :goto_9e

    :cond_9d
    const/4 v0, 0x0

    :goto_9e
    iget p3, p3, Lcom/google/android/gms/internal/zzffw;->zzphq:I

    if-eqz p3, :cond_a3

    goto :goto_a4

    :cond_a3
    const/4 v1, 0x0

    :goto_a4
    invoke-interface {p2, v0, p1, v1, p3}, Lcom/google/android/gms/internal/zzffu$zzh;->zza(ZIZI)I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/internal/zzffw;->zzphq:I

    return-object p0

    :pswitch_ab
    new-instance p1, Lcom/google/android/gms/internal/zzffw$zza;

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/zzffw$zza;-><init>(Lcom/google/android/gms/internal/zzffx;)V

    return-object p1

    :pswitch_b1
    return-object v0

    :pswitch_b2
    sget-object p1, Lcom/google/android/gms/internal/zzffw;->zzphr:Lcom/google/android/gms/internal/zzffw;

    return-object p1

    :pswitch_b5
    new-instance p1, Lcom/google/android/gms/internal/zzffw;

    invoke-direct {p1}, Lcom/google/android/gms/internal/zzffw;-><init>()V

    return-object p1

    nop

    :pswitch_data_bc
    .packed-switch 0x1
        :pswitch_b5
        :pswitch_b2
        :pswitch_b1
        :pswitch_ab
        :pswitch_93
        :pswitch_33
        :pswitch_90
        :pswitch_17
        :pswitch_12
        :pswitch_11
    .end packed-switch
.end method

.method public final zza(Lcom/google/android/gms/internal/zzffg;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/zzffw;->zzphq:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/google/android/gms/internal/zzffg;->zzaa(II)V

    :cond_8
    iget-object v0, p0, Lcom/google/android/gms/internal/zzffw;->zzpgr:Lcom/google/android/gms/internal/zzfio;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/zzfio;->zza(Lcom/google/android/gms/internal/zzffg;)V

    return-void
.end method

.method public final zzho()I
    .registers 4

    iget v0, p0, Lcom/google/android/gms/internal/zzffw;->zzpgs:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    return v0

    :cond_6
    iget v0, p0, Lcom/google/android/gms/internal/zzffw;->zzphq:I

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    const/4 v2, 0x1

    invoke-static {v2, v0}, Lcom/google/android/gms/internal/zzffg;->zzad(II)I

    move-result v0

    add-int/2addr v1, v0

    :cond_11
    iget-object v0, p0, Lcom/google/android/gms/internal/zzffw;->zzpgr:Lcom/google/android/gms/internal/zzfio;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/zzfio;->zzho()I

    move-result v0

    add-int/2addr v1, v0

    iput v1, p0, Lcom/google/android/gms/internal/zzffw;->zzpgs:I

    return v1
.end method
