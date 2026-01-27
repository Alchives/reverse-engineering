.class public abstract Lcom/google/android/gms/fitness/request/zzaf;
.super Lcom/google/android/gms/internal/zzev;

# interfaces
.implements Lcom/google/android/gms/fitness/request/zzae;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzev;-><init>()V

    const-string v0, "com.google.android.gms.fitness.request.IBleScanCallback"

    invoke-virtual {p0, p0, v0}, Lcom/google/android/gms/fitness/request/zzaf;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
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
    if-eq p1, p4, :cond_13

    const/4 p2, 0x2

    if-eq p1, p2, :cond_f

    const/4 p1, 0x0

    return p1

    :cond_f
    invoke-virtual {p0}, Lcom/google/android/gms/fitness/request/zzaf;->onScanStopped()V

    goto :goto_1e

    :cond_13
    sget-object p1, Lcom/google/android/gms/fitness/data/BleDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/zzew;->zza(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/fitness/data/BleDevice;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/fitness/request/zzaf;->onDeviceFound(Lcom/google/android/gms/fitness/data/BleDevice;)V

    :goto_1e
    return p4
.end method
