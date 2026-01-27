package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* loaded from: classes.dex */
public final class zzcew extends zzeu implements zzceu {
    /* access modifiers changed from: package-private */
    public zzcew(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.location.internal.IFusedLocationProviderCallback");
    }

    @Override // com.google.android.gms.internal.zzceu
    public final void zza(zzceo zzceo) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzceo);
        zzc(1, zzbe);
    }
}
