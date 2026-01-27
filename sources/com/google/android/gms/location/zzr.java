package com.google.android.gms.location;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.internal.zzeu;
import com.google.android.gms.internal.zzew;

/* loaded from: classes.dex */
public final class zzr extends zzeu implements zzp {
    /* access modifiers changed from: package-private */
    public zzr(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.location.ILocationCallback");
    }

    @Override // com.google.android.gms.location.zzp
    public final void onLocationAvailability(LocationAvailability locationAvailability) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, locationAvailability);
        zzc(2, zzbe);
    }

    @Override // com.google.android.gms.location.zzp
    public final void onLocationResult(LocationResult locationResult) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, locationResult);
        zzc(1, zzbe);
    }
}
