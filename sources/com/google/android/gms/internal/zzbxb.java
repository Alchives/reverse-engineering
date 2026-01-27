package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.result.DataSourcesResult;

/* loaded from: classes.dex */
public final class zzbxb extends zzeu implements zzbwz {
    /* access modifiers changed from: package-private */
    public zzbxb(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IDataSourcesCallback");
    }

    @Override // com.google.android.gms.internal.zzbwz
    public final void zza(DataSourcesResult dataSourcesResult) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, dataSourcesResult);
        zzc(1, zzbe);
    }
}
