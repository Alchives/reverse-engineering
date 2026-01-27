package com.google.android.gms.location;

import android.location.Location;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.internal.zzeu;
import com.google.android.gms.internal.zzew;

/* loaded from: classes.dex */
public final class zzu extends zzeu implements zzs {
    /* access modifiers changed from: package-private */
    public zzu(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.location.ILocationListener");
    }

    @Override // com.google.android.gms.location.zzs
    public final void onLocationChanged(Location location) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, location);
        zzc(1, zzbe);
    }
}
