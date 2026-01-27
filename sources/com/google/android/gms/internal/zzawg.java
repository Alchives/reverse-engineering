package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.auth.api.credentials.Credential;

/* loaded from: classes.dex */
public final class zzawg implements Parcelable.Creator<zzawf> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzawf createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        Credential credential = null;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            if ((65535 & readInt) != 1) {
                zzbfn.zzb(parcel, readInt);
            } else {
                credential = (Credential) zzbfn.zza(parcel, readInt, Credential.CREATOR);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new zzawf(credential);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzawf[] newArray(int i) {
        return new zzawf[i];
    }
}
