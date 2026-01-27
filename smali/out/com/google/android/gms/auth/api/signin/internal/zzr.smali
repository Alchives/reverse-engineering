.class public abstract Lcom/google/android/gms/auth/api/signin/internal/zzr;
.super Lcom/google/android/gms/internal/zzev;

# interfaces
.implements Lcom/google/android/gms/auth/api/signin/internal/zzq;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/zzev;-><init>()V

    const-string v0, "com.google.android.gms.auth.api.signin.internal.IRevocationService"

    invoke-virtual {p0, p0, v0}, Lcom/google/android/gms/auth/api/signin/internal/zzr;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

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

    move-result p2

    const/4 p3, 0x1

    if-eqz p2, :cond_8

    return p3

    :cond_8
    if-eq p1, p3, :cond_13

    const/4 p2, 0x2

    if-eq p1, p2, :cond_f

    const/4 p1, 0x0

    return p1

    :cond_f
    invoke-virtual {p0}, Lcom/google/android/gms/auth/api/signin/internal/zzr;->zzabp()V

    goto :goto_16

    :cond_13
    invoke-virtual {p0}, Lcom/google/android/gms/auth/api/signin/internal/zzr;->zzabo()V

    :goto_16
    return p3
.end method
