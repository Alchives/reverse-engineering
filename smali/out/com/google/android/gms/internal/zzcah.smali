.class public abstract Lcom/google/android/gms/internal/zzcah;
.super Lcom/google/android/gms/internal/zzev;

# interfaces
.implements Lcom/google/android/gms/internal/zzcag;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzev;-><init>()V

    const-string v0, "com.google.android.gms.fitness.internal.ble.IBleDevicesCallback"

    invoke-virtual {p0, p0, v0}, Lcom/google/android/gms/internal/zzcah;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static zzbb(Landroid/os/IBinder;)Lcom/google/android/gms/internal/zzcag;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.google.android.gms.fitness.internal.ble.IBleDevicesCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    instance-of v1, v0, Lcom/google/android/gms/internal/zzcag;

    if-eqz v1, :cond_11

    check-cast v0, Lcom/google/android/gms/internal/zzcag;

    return-object v0

    :cond_11
    new-instance v0, Lcom/google/android/gms/internal/zzcai;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/zzcai;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/android/gms/internal/zzev;->zza(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p3

    const/4 p4, 0x1

    if-eqz p3, :cond_8

    return p4

    :cond_8
    if-ne p1, p4, :cond_16

    sget-object p1, Lcom/google/android/gms/fitness/result/BleDevicesResult;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/zzew;->zza(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/fitness/result/BleDevicesResult;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/zzcah;->zza(Lcom/google/android/gms/fitness/result/BleDevicesResult;)V

    return p4

    :cond_16
    const/4 p1, 0x0

    return p1
.end method
