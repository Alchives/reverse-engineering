.class public final Lcom/google/android/gms/internal/zzfkg;
.super Lcom/google/android/gms/internal/zzffu;

# interfaces
.implements Lcom/google/android/gms/internal/zzfhg;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/zzfkg$zza;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/zzffu<",
        "Lcom/google/android/gms/internal/zzfkg;",
        "Lcom/google/android/gms/internal/zzfkg$zza;",
        ">;",
        "Lcom/google/android/gms/internal/zzfhg;"
    }
.end annotation


# static fields
.field private static volatile zzbbk:Lcom/google/android/gms/internal/zzfhk;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzfhk<",
            "Lcom/google/android/gms/internal/zzfkg;",
            ">;"
        }
    .end annotation
.end field

.field private static final zzppn:Lcom/google/android/gms/internal/zzfkg;


# instance fields
.field private zzlwy:I

.field private zzppk:I

.field private zzppl:Ljava/lang/String;

.field private zzppm:Lcom/google/android/gms/internal/zzfgd;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzfgd<",
            "Lcom/google/android/gms/internal/zzfep;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/google/android/gms/internal/zzfkg;

    invoke-direct {v0}, Lcom/google/android/gms/internal/zzfkg;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/zzfkg;->zzppn:Lcom/google/android/gms/internal/zzfkg;

    sget v1, Lcom/google/android/gms/internal/zzffu$zzg;->zzphh:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Lcom/google/android/gms/internal/zzffu;->zza(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Lcom/google/android/gms/internal/zzffu;->zzpgr:Lcom/google/android/gms/internal/zzfio;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/zzfio;->zzbiy()V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzffu;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    invoke-static {}, Lcom/google/android/gms/internal/zzfkg;->zzcxo()Lcom/google/android/gms/internal/zzfgd;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    return-void
.end method

.method public static zzdap()Lcom/google/android/gms/internal/zzfkg;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/zzfkg;->zzppn:Lcom/google/android/gms/internal/zzfkg;

    return-object v0
.end method

.method static synthetic zzdaq()Lcom/google/android/gms/internal/zzfkg;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/zzfkg;->zzppn:Lcom/google/android/gms/internal/zzfkg;

    return-object v0
.end method


# virtual methods
.method public final getCode()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/zzfkg;->zzppk:I

    return v0
.end method

.method public final getMessage()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    return-object v0
.end method

.method protected final zza(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    sget-object v0, Lcom/google/android/gms/internal/zzfkh;->zzbbi:[I

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    aget p1, v0, p1

    const/4 v0, 0x0

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_10e

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1

    :pswitch_11
    return-object v2

    :pswitch_12
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1

    :pswitch_17
    sget-object p1, Lcom/google/android/gms/internal/zzfkg;->zzbbk:Lcom/google/android/gms/internal/zzfhk;

    if-nez p1, :cond_30

    const-class p1, Lcom/google/android/gms/internal/zzfkg;

    monitor-enter p1

    :try_start_1e
    sget-object p2, Lcom/google/android/gms/internal/zzfkg;->zzbbk:Lcom/google/android/gms/internal/zzfhk;

    if-nez p2, :cond_2b

    new-instance p2, Lcom/google/android/gms/internal/zzffu$zzb;

    sget-object p3, Lcom/google/android/gms/internal/zzfkg;->zzppn:Lcom/google/android/gms/internal/zzfkg;

    invoke-direct {p2, p3}, Lcom/google/android/gms/internal/zzffu$zzb;-><init>(Lcom/google/android/gms/internal/zzffu;)V

    sput-object p2, Lcom/google/android/gms/internal/zzfkg;->zzbbk:Lcom/google/android/gms/internal/zzfhk;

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
    sget-object p1, Lcom/google/android/gms/internal/zzfkg;->zzbbk:Lcom/google/android/gms/internal/zzfhk;

    return-object p1

    :pswitch_33
    check-cast p2, Lcom/google/android/gms/internal/zzffb;

    check-cast p3, Lcom/google/android/gms/internal/zzffm;

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3a
    :goto_3a
    if-nez v0, :cond_b2

    :try_start_3c
    invoke-virtual {p2}, Lcom/google/android/gms/internal/zzffb;->zzcvt()I

    move-result p1

    if-eqz p1, :cond_8e

    const/16 v2, 0x8

    if-eq p1, v2, :cond_87

    const/16 v2, 0x12

    if-eq p1, v2, :cond_80

    const/16 v2, 0x1a

    if-eq p1, v2, :cond_55

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/zzffu;->zza(ILcom/google/android/gms/internal/zzffb;)Z

    move-result p1

    if-nez p1, :cond_3a

    goto :goto_8e

    :cond_55
    iget-object p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    invoke-interface {p1}, Lcom/google/android/gms/internal/zzfgd;->zzcvi()Z

    move-result p1

    if-nez p1, :cond_70

    iget-object p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    invoke-interface {p1}, Lcom/google/android/gms/internal/zzfgd;->size()I

    move-result v2

    if-nez v2, :cond_68

    const/16 v2, 0xa

    goto :goto_6a

    :cond_68
    shl-int/lit8 v2, v2, 0x1

    :goto_6a
    invoke-interface {p1, v2}, Lcom/google/android/gms/internal/zzfgd;->zzly(I)Lcom/google/android/gms/internal/zzfgd;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    :cond_70
    iget-object p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    invoke-static {}, Lcom/google/android/gms/internal/zzfep;->zzcvk()Lcom/google/android/gms/internal/zzfep;

    move-result-object v2

    invoke-virtual {p2, v2, p3}, Lcom/google/android/gms/internal/zzffb;->zza(Lcom/google/android/gms/internal/zzffu;Lcom/google/android/gms/internal/zzffm;)Lcom/google/android/gms/internal/zzffu;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/zzfep;

    invoke-interface {p1, v2}, Lcom/google/android/gms/internal/zzfgd;->add(Ljava/lang/Object;)Z

    goto :goto_3a

    :cond_80
    invoke-virtual {p2}, Lcom/google/android/gms/internal/zzffb;->zzcwa()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    goto :goto_3a

    :cond_87
    invoke-virtual {p2}, Lcom/google/android/gms/internal/zzffb;->zzcvw()I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppk:I
    :try_end_8d
    .catch Lcom/google/android/gms/internal/zzfge; {:try_start_3c .. :try_end_8d} :catch_a6
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_8d} :catch_92
    .catchall {:try_start_3c .. :try_end_8d} :catchall_90

    goto :goto_3a

    :cond_8e
    :goto_8e
    const/4 v0, 0x1

    goto :goto_3a

    :catchall_90
    move-exception p1

    goto :goto_b1

    :catch_92
    move-exception p1

    :try_start_93
    new-instance p2, Ljava/lang/RuntimeException;

    new-instance p3, Lcom/google/android/gms/internal/zzfge;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Lcom/google/android/gms/internal/zzfge;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Lcom/google/android/gms/internal/zzfge;->zzi(Lcom/google/android/gms/internal/zzfhe;)Lcom/google/android/gms/internal/zzfge;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_a6
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    invoke-virtual {p1, p0}, Lcom/google/android/gms/internal/zzfge;->zzi(Lcom/google/android/gms/internal/zzfhe;)Lcom/google/android/gms/internal/zzfge;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
    :try_end_b1
    .catchall {:try_start_93 .. :try_end_b1} :catchall_90

    :goto_b1
    throw p1

    :cond_b2
    :pswitch_b2
    sget-object p1, Lcom/google/android/gms/internal/zzfkg;->zzppn:Lcom/google/android/gms/internal/zzfkg;

    return-object p1

    :pswitch_b5
    check-cast p2, Lcom/google/android/gms/internal/zzffu$zzh;

    check-cast p3, Lcom/google/android/gms/internal/zzfkg;

    iget p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppk:I

    if-eqz p1, :cond_bf

    const/4 v2, 0x1

    goto :goto_c0

    :cond_bf
    const/4 v2, 0x0

    :goto_c0
    iget v3, p3, Lcom/google/android/gms/internal/zzfkg;->zzppk:I

    if-eqz v3, :cond_c5

    const/4 v0, 0x1

    :cond_c5
    invoke-interface {p2, v2, p1, v0, v3}, Lcom/google/android/gms/internal/zzffu$zzh;->zza(ZIZI)I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppk:I

    iget-object p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v1

    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    iget-object v2, p3, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    xor-int/2addr v1, v2

    iget-object v2, p3, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    invoke-interface {p2, p1, v0, v1, v2}, Lcom/google/android/gms/internal/zzffu$zzh;->zza(ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    iget-object p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    iget-object v0, p3, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    invoke-interface {p2, p1, v0}, Lcom/google/android/gms/internal/zzffu$zzh;->zza(Lcom/google/android/gms/internal/zzfgd;Lcom/google/android/gms/internal/zzfgd;)Lcom/google/android/gms/internal/zzfgd;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    sget-object p1, Lcom/google/android/gms/internal/zzffu$zzf;->zzphb:Lcom/google/android/gms/internal/zzffu$zzf;

    if-ne p2, p1, :cond_f8

    iget p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzlwy:I

    iget p2, p3, Lcom/google/android/gms/internal/zzfkg;->zzlwy:I

    or-int/2addr p1, p2

    iput p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzlwy:I

    :cond_f8
    return-object p0

    :pswitch_f9
    new-instance p1, Lcom/google/android/gms/internal/zzfkg$zza;

    invoke-direct {p1, v2}, Lcom/google/android/gms/internal/zzfkg$zza;-><init>(Lcom/google/android/gms/internal/zzfkh;)V

    return-object p1

    :pswitch_ff
    iget-object p1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    invoke-interface {p1}, Lcom/google/android/gms/internal/zzfgd;->zzbiy()V

    return-object v2

    :pswitch_105
    sget-object p1, Lcom/google/android/gms/internal/zzfkg;->zzppn:Lcom/google/android/gms/internal/zzfkg;

    return-object p1

    :pswitch_108
    new-instance p1, Lcom/google/android/gms/internal/zzfkg;

    invoke-direct {p1}, Lcom/google/android/gms/internal/zzfkg;-><init>()V

    return-object p1

    :pswitch_data_10e
    .packed-switch 0x1
        :pswitch_108
        :pswitch_105
        :pswitch_ff
        :pswitch_f9
        :pswitch_b5
        :pswitch_33
        :pswitch_b2
        :pswitch_17
        :pswitch_12
        :pswitch_11
    .end packed-switch
.end method

.method public final zza(Lcom/google/android/gms/internal/zzffg;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/zzfkg;->zzppk:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/google/android/gms/internal/zzffg;->zzaa(II)V

    :cond_8
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/internal/zzffg;->zzn(ILjava/lang/String;)V

    :cond_16
    const/4 v0, 0x0

    :goto_17
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    invoke-interface {v1}, Lcom/google/android/gms/internal/zzfgd;->size()I

    move-result v1

    if-ge v0, v1, :cond_2e

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    invoke-interface {v2, v0}, Lcom/google/android/gms/internal/zzfgd;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/zzfhe;

    invoke-virtual {p1, v1, v2}, Lcom/google/android/gms/internal/zzffg;->zza(ILcom/google/android/gms/internal/zzfhe;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_2e
    iget-object v0, p0, Lcom/google/android/gms/internal/zzfkg;->zzpgr:Lcom/google/android/gms/internal/zzfio;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/zzfio;->zza(Lcom/google/android/gms/internal/zzffg;)V

    return-void
.end method

.method public final zzho()I
    .registers 5

    iget v0, p0, Lcom/google/android/gms/internal/zzfkg;->zzpgs:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    return v0

    :cond_6
    iget v0, p0, Lcom/google/android/gms/internal/zzfkg;->zzppk:I

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    const/4 v2, 0x1

    invoke-static {v2, v0}, Lcom/google/android/gms/internal/zzffg;->zzad(II)I

    move-result v0

    add-int/2addr v0, v1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_23

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/google/android/gms/internal/zzfkg;->zzppl:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/zzffg;->zzo(ILjava/lang/String;)I

    move-result v2

    add-int/2addr v0, v2

    :cond_23
    :goto_23
    iget-object v2, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    invoke-interface {v2}, Lcom/google/android/gms/internal/zzfgd;->size()I

    move-result v2

    if-ge v1, v2, :cond_3c

    const/4 v2, 0x3

    iget-object v3, p0, Lcom/google/android/gms/internal/zzfkg;->zzppm:Lcom/google/android/gms/internal/zzfgd;

    invoke-interface {v3, v1}, Lcom/google/android/gms/internal/zzfgd;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/zzfhe;

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/zzffg;->zzc(ILcom/google/android/gms/internal/zzfhe;)I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_3c
    iget-object v1, p0, Lcom/google/android/gms/internal/zzfkg;->zzpgr:Lcom/google/android/gms/internal/zzfio;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/zzfio;->zzho()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/google/android/gms/internal/zzfkg;->zzpgs:I

    return v0
.end method
