package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.result.DailyTotalResult;

/* loaded from: classes.dex */
public final class zzbwv extends zzeu implements zzbwt {
    /* access modifiers changed from: package-private */
    public zzbwv(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IDailyTotalCallback");
    }

    @Override // com.google.android.gms.internal.zzbwt
    public final void zza(DailyTotalResult dailyTotalResult) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, dailyTotalResult);
        zzc(1, zzbe);
    }
}
