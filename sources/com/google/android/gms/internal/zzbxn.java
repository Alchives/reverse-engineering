package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.request.GoalsReadRequest;

/* loaded from: classes.dex */
public final class zzbxn extends zzeu implements zzbxm {
    /* access modifiers changed from: package-private */
    public zzbxn(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IGoogleFitGoalsApi");
    }

    @Override // com.google.android.gms.internal.zzbxm
    public final void zza(GoalsReadRequest goalsReadRequest) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, goalsReadRequest);
        zzb(1, zzbe);
    }
}
