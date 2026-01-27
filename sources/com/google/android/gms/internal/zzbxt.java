package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.request.DataSourcesRequest;
import com.google.android.gms.fitness.request.zzao;
import com.google.android.gms.fitness.request.zzar;

/* loaded from: classes.dex */
public final class zzbxt extends zzeu implements zzbxs {
    /* access modifiers changed from: package-private */
    public zzbxt(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IGoogleFitSensorsApi");
    }

    @Override // com.google.android.gms.internal.zzbxs
    public final void zza(DataSourcesRequest dataSourcesRequest) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, dataSourcesRequest);
        zzb(1, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxs
    public final void zza(zzao zzao) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzao);
        zzb(2, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxs
    public final void zza(zzar zzar) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzar);
        zzb(3, zzbe);
    }
}
