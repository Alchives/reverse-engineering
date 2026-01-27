package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.service.FitnessSensorServiceRequest;

/* loaded from: classes.dex */
public abstract class zzcap extends zzev implements zzcao {
    public zzcap() {
        attachInterface(this, "com.google.android.gms.fitness.internal.service.IFitnessSensorService");
    }

    @Override // android.os.Binder
    public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        if (zza(i, parcel, parcel2, i2)) {
            return true;
        }
        if (i == 1) {
            zza((zzcak) zzew.zza(parcel, zzcak.CREATOR), zzbxa.zzau(parcel.readStrongBinder()));
        } else if (i == 2) {
            zza((FitnessSensorServiceRequest) zzew.zza(parcel, FitnessSensorServiceRequest.CREATOR), zzbyg.zzba(parcel.readStrongBinder()));
        } else if (i != 3) {
            return false;
        } else {
            zza((zzcam) zzew.zza(parcel, zzcam.CREATOR), zzbyg.zzba(parcel.readStrongBinder()));
        }
        return true;
    }
}
