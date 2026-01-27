.class public final Lcom/google/android/gms/internal/zzcfq;
.super Lcom/google/android/gms/internal/zzbfm;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/internal/zzcfq;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private zzeeo:Landroid/app/PendingIntent;

.field private zzikz:I

.field private zzilc:Lcom/google/android/gms/internal/zzceu;

.field private zzima:Lcom/google/android/gms/internal/zzcfo;

.field private zzimb:Lcom/google/android/gms/location/zzs;

.field private zzimc:Lcom/google/android/gms/location/zzp;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/gms/internal/zzcfr;

    invoke-direct {v0}, Lcom/google/android/gms/internal/zzcfr;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/zzcfq;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>(ILcom/google/android/gms/internal/zzcfo;Landroid/os/IBinder;Landroid/app/PendingIntent;Landroid/os/IBinder;Landroid/os/IBinder;)V
    .registers 7

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzbfm;-><init>()V

    iput p1, p0, Lcom/google/android/gms/internal/zzcfq;->zzikz:I

    iput-object p2, p0, Lcom/google/android/gms/internal/zzcfq;->zzima:Lcom/google/android/gms/internal/zzcfo;

    const/4 p1, 0x0

    if-nez p3, :cond_c

    move-object p2, p1

    goto :goto_10

    :cond_c
    invoke-static {p3}, Lcom/google/android/gms/location/zzt;->zzbe(Landroid/os/IBinder;)Lcom/google/android/gms/location/zzs;

    move-result-object p2

    :goto_10
    iput-object p2, p0, Lcom/google/android/gms/internal/zzcfq;->zzimb:Lcom/google/android/gms/location/zzs;

    iput-object p4, p0, Lcom/google/android/gms/internal/zzcfq;->zzeeo:Landroid/app/PendingIntent;

    if-nez p5, :cond_18

    move-object p2, p1

    goto :goto_1c

    :cond_18
    invoke-static {p5}, Lcom/google/android/gms/location/zzq;->zzbd(Landroid/os/IBinder;)Lcom/google/android/gms/location/zzp;

    move-result-object p2

    :goto_1c
    iput-object p2, p0, Lcom/google/android/gms/internal/zzcfq;->zzimc:Lcom/google/android/gms/location/zzp;

    if-nez p6, :cond_21

    goto :goto_36

    :cond_21
    if-nez p6, :cond_24

    goto :goto_36

    :cond_24
    const-string p1, "com.google.android.gms.location.internal.IFusedLocationProviderCallback"

    invoke-interface {p6, p1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p1

    instance-of p2, p1, Lcom/google/android/gms/internal/zzceu;

    if-eqz p2, :cond_31

    check-cast p1, Lcom/google/android/gms/internal/zzceu;

    goto :goto_36

    :cond_31
    new-instance p1, Lcom/google/android/gms/internal/zzcew;

    invoke-direct {p1, p6}, Lcom/google/android/gms/internal/zzcew;-><init>(Landroid/os/IBinder;)V

    :goto_36
    iput-object p1, p0, Lcom/google/android/gms/internal/zzcfq;->zzilc:Lcom/google/android/gms/internal/zzceu;

    return-void
.end method

.method public static zza(Lcom/google/android/gms/location/zzp;Lcom/google/android/gms/internal/zzceu;)Lcom/google/android/gms/internal/zzcfq;
    .registers 10

    new-instance v7, Lcom/google/android/gms/internal/zzcfq;

    invoke-interface {p0}, Lcom/google/android/gms/location/zzp;->asBinder()Landroid/os/IBinder;

    move-result-object v5

    if-eqz p1, :cond_d

    invoke-interface {p1}, Lcom/google/android/gms/internal/zzceu;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    move-object v6, p0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/internal/zzcfq;-><init>(ILcom/google/android/gms/internal/zzcfo;Landroid/os/IBinder;Landroid/app/PendingIntent;Landroid/os/IBinder;Landroid/os/IBinder;)V

    return-object v7
.end method

.method public static zza(Lcom/google/android/gms/location/zzs;Lcom/google/android/gms/internal/zzceu;)Lcom/google/android/gms/internal/zzcfq;
    .registers 10

    new-instance v7, Lcom/google/android/gms/internal/zzcfq;

    invoke-interface {p0}, Lcom/google/android/gms/location/zzs;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    if-eqz p1, :cond_d

    invoke-interface {p1}, Lcom/google/android/gms/internal/zzceu;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    move-object v6, p0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/internal/zzcfq;-><init>(ILcom/google/android/gms/internal/zzcfo;Landroid/os/IBinder;Landroid/app/PendingIntent;Landroid/os/IBinder;Landroid/os/IBinder;)V

    return-object v7
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 8

    invoke-static {p1}, Lcom/google/android/gms/internal/zzbfp;->zze(Landroid/os/Parcel;)I

    move-result v0

    iget v1, p0, Lcom/google/android/gms/internal/zzcfq;->zzikz:I

    const/4 v2, 0x1

    invoke-static {p1, v2, v1}, Lcom/google/android/gms/internal/zzbfp;->zzc(Landroid/os/Parcel;II)V

    iget-object v1, p0, Lcom/google/android/gms/internal/zzcfq;->zzima:Lcom/google/android/gms/internal/zzcfo;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v2, v1, p2, v3}, Lcom/google/android/gms/internal/zzbfp;->zza(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    iget-object v1, p0, Lcom/google/android/gms/internal/zzcfq;->zzimb:Lcom/google/android/gms/location/zzs;

    const/4 v2, 0x0

    if-nez v1, :cond_18

    move-object v1, v2

    goto :goto_1c

    :cond_18
    invoke-interface {v1}, Lcom/google/android/gms/location/zzs;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    :goto_1c
    const/4 v4, 0x3

    invoke-static {p1, v4, v1, v3}, Lcom/google/android/gms/internal/zzbfp;->zza(Landroid/os/Parcel;ILandroid/os/IBinder;Z)V

    const/4 v1, 0x4

    iget-object v4, p0, Lcom/google/android/gms/internal/zzcfq;->zzeeo:Landroid/app/PendingIntent;

    invoke-static {p1, v1, v4, p2, v3}, Lcom/google/android/gms/internal/zzbfp;->zza(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    const/4 p2, 0x5

    iget-object v1, p0, Lcom/google/android/gms/internal/zzcfq;->zzimc:Lcom/google/android/gms/location/zzp;

    if-nez v1, :cond_2d

    move-object v1, v2

    goto :goto_31

    :cond_2d
    invoke-interface {v1}, Lcom/google/android/gms/location/zzp;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    :goto_31
    invoke-static {p1, p2, v1, v3}, Lcom/google/android/gms/internal/zzbfp;->zza(Landroid/os/Parcel;ILandroid/os/IBinder;Z)V

    const/4 p2, 0x6

    iget-object v1, p0, Lcom/google/android/gms/internal/zzcfq;->zzilc:Lcom/google/android/gms/internal/zzceu;

    if-nez v1, :cond_3a

    goto :goto_3e

    :cond_3a
    invoke-interface {v1}, Lcom/google/android/gms/internal/zzceu;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    :goto_3e
    invoke-static {p1, p2, v2, v3}, Lcom/google/android/gms/internal/zzbfp;->zza(Landroid/os/Parcel;ILandroid/os/IBinder;Z)V

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/zzbfp;->zzai(Landroid/os/Parcel;I)V

    return-void
.end method
