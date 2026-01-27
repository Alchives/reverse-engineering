package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.result.GoalsResult;

/* loaded from: classes.dex */
public final class zzbxh extends zzeu implements zzbxf {
    /* access modifiers changed from: package-private */
    public zzbxh(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IGoalsReadCallback");
    }

    @Override // com.google.android.gms.internal.zzbxf
    public final void zza(GoalsResult goalsResult) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, goalsResult);
        zzc(1, zzbe);
    }
}
