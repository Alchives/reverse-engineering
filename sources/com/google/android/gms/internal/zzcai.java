package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.result.BleDevicesResult;

/* loaded from: classes.dex */
public final class zzcai extends zzeu implements zzcag {
    /* access modifiers changed from: package-private */
    public zzcai(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.ble.IBleDevicesCallback");
    }

    @Override // com.google.android.gms.internal.zzcag
    public final void zza(BleDevicesResult bleDevicesResult) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, bleDevicesResult);
        zzc(1, zzbe);
    }
}
