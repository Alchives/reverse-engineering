package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.result.DataReadResult;

/* loaded from: classes.dex */
public final class zzbwy extends zzeu implements zzbww {
    /* access modifiers changed from: package-private */
    public zzbwy(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IDataReadCallback");
    }

    @Override // com.google.android.gms.internal.zzbww
    public final void zza(DataReadResult dataReadResult) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, dataReadResult);
        zzc(1, zzbe);
    }
}
