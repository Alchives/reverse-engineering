package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
public final class zzcep implements Parcelable.Creator<zzceo> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzceo createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        Status status = null;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            if ((65535 & readInt) != 1) {
                zzbfn.zzb(parcel, readInt);
            } else {
                status = (Status) zzbfn.zza(parcel, readInt, Status.CREATOR);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new zzceo(status);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzceo[] newArray(int i) {
        return new zzceo[i];
    }
}
