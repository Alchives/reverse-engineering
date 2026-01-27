package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* loaded from: classes.dex */
public final class zzawo extends zzeu implements zzawn {
    /* access modifiers changed from: package-private */
    public zzawo(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.auth.api.phone.internal.ISmsRetrieverApiService");
    }

    @Override // com.google.android.gms.internal.zzawn
    public final void zza(zzawp zzawp) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzawp);
        zzb(1, zzbe);
    }
}
