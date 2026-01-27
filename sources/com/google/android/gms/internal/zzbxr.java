package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.request.zzaj;
import com.google.android.gms.fitness.request.zzbj;
import com.google.android.gms.fitness.request.zzbn;

/* loaded from: classes.dex */
public final class zzbxr extends zzeu implements zzbxq {
    /* access modifiers changed from: package-private */
    public zzbxr(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IGoogleFitRecordingApi");
    }

    @Override // com.google.android.gms.internal.zzbxq
    public final void zza(zzaj zzaj) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzaj);
        zzb(3, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxq
    public final void zza(zzbj zzbj) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzbj);
        zzb(1, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxq
    public final void zza(zzbn zzbn) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzbn);
        zzb(2, zzbe);
    }
}
