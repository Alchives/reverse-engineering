package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.result.DataTypeResult;

/* loaded from: classes.dex */
public final class zzbxe extends zzeu implements zzbxc {
    /* access modifiers changed from: package-private */
    public zzbxe(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IDataTypeCallback");
    }

    @Override // com.google.android.gms.internal.zzbxc
    public final void zza(DataTypeResult dataTypeResult) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, dataTypeResult);
        zzc(1, zzbe);
    }
}
