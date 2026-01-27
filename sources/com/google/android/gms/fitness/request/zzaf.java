package com.google.android.gms.fitness.request;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.data.BleDevice;
import com.google.android.gms.internal.zzev;
import com.google.android.gms.internal.zzew;

/* loaded from: classes.dex */
public abstract class zzaf extends zzev implements zzae {
    public zzaf() {
        attachInterface(this, "com.google.android.gms.fitness.request.IBleScanCallback");
    }

    @Override // android.os.Binder
    public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        if (zza(i, parcel, parcel2, i2)) {
            return true;
        }
        if (i == 1) {
            onDeviceFound((BleDevice) zzew.zza(parcel, BleDevice.CREATOR));
        } else if (i != 2) {
            return false;
        } else {
            onScanStopped();
        }
        return true;
    }
}
