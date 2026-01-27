package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.request.StartBleScanRequest;
import com.google.android.gms.fitness.request.zzah;
import com.google.android.gms.fitness.request.zzbh;
import com.google.android.gms.fitness.request.zzbl;
import com.google.android.gms.fitness.request.zze;

/* loaded from: classes.dex */
public final class zzbxj extends zzeu implements zzbxi {
    /* access modifiers changed from: package-private */
    public zzbxj(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IGoogleFitBleApi");
    }

    @Override // com.google.android.gms.internal.zzbxi
    public final void zza(StartBleScanRequest startBleScanRequest) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, startBleScanRequest);
        zzb(1, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxi
    public final void zza(zzah zzah) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzah);
        zzb(5, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxi
    public final void zza(zzbh zzbh) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzbh);
        zzb(2, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxi
    public final void zza(zzbl zzbl) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzbl);
        zzb(4, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxi
    public final void zza(zze zze) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zze);
        zzb(3, zzbe);
    }
}
