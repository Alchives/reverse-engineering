package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.request.DataTypeCreateRequest;
import com.google.android.gms.fitness.request.zzaa;
import com.google.android.gms.fitness.request.zzs;

/* loaded from: classes.dex */
public final class zzbxl extends zzeu implements zzbxk {
    /* access modifiers changed from: package-private */
    public zzbxl(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IGoogleFitConfigApi");
    }

    @Override // com.google.android.gms.internal.zzbxk
    public final void zza(DataTypeCreateRequest dataTypeCreateRequest) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, dataTypeCreateRequest);
        zzb(1, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxk
    public final void zza(zzaa zzaa) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzaa);
        zzb(22, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxk
    public final void zza(zzs zzs) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzs);
        zzb(2, zzbe);
    }
}
