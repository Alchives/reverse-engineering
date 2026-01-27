package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes.dex */
public final class zzcea implements Parcelable.Creator<zzcdz> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzcdz createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        zzcdx zzcdx = null;
        IBinder iBinder = null;
        IBinder iBinder2 = null;
        int i = 1;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i2 = 65535 & readInt;
            if (i2 == 1) {
                i = zzbfn.zzg(parcel, readInt);
            } else if (i2 == 2) {
                zzcdx = (zzcdx) zzbfn.zza(parcel, readInt, zzcdx.CREATOR);
            } else if (i2 == 3) {
                iBinder = zzbfn.zzr(parcel, readInt);
            } else if (i2 != 4) {
                zzbfn.zzb(parcel, readInt);
            } else {
                iBinder2 = zzbfn.zzr(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new zzcdz(i, zzcdx, iBinder, iBinder2);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzcdz[] newArray(int i) {
        return new zzcdz[i];
    }
}
