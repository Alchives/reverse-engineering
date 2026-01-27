package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.result.SessionReadResult;

/* loaded from: classes.dex */
public final class zzbyb extends zzeu implements zzbxz {
    /* access modifiers changed from: package-private */
    public zzbyb(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.ISessionReadCallback");
    }

    @Override // com.google.android.gms.internal.zzbxz
    public final void zza(SessionReadResult sessionReadResult) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, sessionReadResult);
        zzc(1, zzbe);
    }
}
