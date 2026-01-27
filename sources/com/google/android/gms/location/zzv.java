package com.google.android.gms.location;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzv implements Parcelable.Creator<LocationAvailability> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ LocationAvailability createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        long j = 0;
        zzae[] zzaeArr = null;
        int i = 1000;
        int i2 = 1;
        int i3 = 1;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i4 = 65535 & readInt;
            if (i4 == 1) {
                i2 = zzbfn.zzg(parcel, readInt);
            } else if (i4 == 2) {
                i3 = zzbfn.zzg(parcel, readInt);
            } else if (i4 == 3) {
                j = zzbfn.zzi(parcel, readInt);
            } else if (i4 == 4) {
                i = zzbfn.zzg(parcel, readInt);
            } else if (i4 != 5) {
                zzbfn.zzb(parcel, readInt);
            } else {
                zzaeArr = (zzae[]) zzbfn.zzb(parcel, readInt, zzae.CREATOR);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new LocationAvailability(i, i2, i3, j, zzaeArr);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ LocationAvailability[] newArray(int i) {
        return new LocationAvailability[i];
    }
}
