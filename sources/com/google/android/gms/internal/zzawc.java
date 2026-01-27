package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.auth.api.credentials.Credential;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
public abstract class zzawc extends zzev implements zzawb {
    public zzawc() {
        attachInterface(this, "com.google.android.gms.auth.api.credentials.internal.ICredentialsCallbacks");
    }

    @Override // android.os.Binder
    public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        if (zza(i, parcel, parcel2, i2)) {
            return true;
        }
        if (i == 1) {
            zza((Status) zzew.zza(parcel, Status.CREATOR), (Credential) zzew.zza(parcel, Credential.CREATOR));
        } else if (i == 2) {
            zze((Status) zzew.zza(parcel, Status.CREATOR));
        } else if (i != 3) {
            return false;
        } else {
            zza((Status) zzew.zza(parcel, Status.CREATOR), parcel.readString());
        }
        parcel2.writeNoException();
        return true;
    }
}
