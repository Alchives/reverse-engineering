package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.result.SessionStopResult;

/* loaded from: classes.dex */
public final class zzbye extends zzeu implements zzbyc {
    /* access modifiers changed from: package-private */
    public zzbye(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.ISessionStopCallback");
    }

    @Override // com.google.android.gms.internal.zzbyc
    public final void zza(SessionStopResult sessionStopResult) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, sessionStopResult);
        zzc(1, zzbe);
    }
}
