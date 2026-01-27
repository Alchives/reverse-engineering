package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
public final class zzbyh extends zzeu implements zzbyf {
    /* access modifiers changed from: package-private */
    public zzbyh(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IStatusCallback");
    }

    @Override // com.google.android.gms.internal.zzbyf
    public final void zzn(Status status) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, status);
        zzc(1, zzbe);
    }
}
